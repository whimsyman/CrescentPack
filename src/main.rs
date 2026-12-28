use crescent_surfaces::{render, Recipe};
use sha2::{Digest, Sha256};
use std::{fs, path::PathBuf, time::Instant};
fn main() -> Result<(), String> {
    let mut args = std::env::args().skip(1);
    let dir = PathBuf::from(args.next().unwrap_or_else(|| "Library".into()));
    let size = args
        .next()
        .unwrap_or_else(|| "1024".into())
        .parse::<usize>()
        .map_err(|e| e.to_string())?;
    let filter = args.next().unwrap_or_default();
    let catalog: Vec<Recipe> =
        serde_json::from_str(include_str!("../Assets/surfaces.json")).map_err(|e| e.to_string())?;
    let swatches = dir.join("Swatches");
    fs::create_dir_all(&swatches).map_err(|e| e.to_string())?;
    let mut bytes = 0;
    let mut count = 0;
    let start = Instant::now();
    for r in &catalog {
        if !r.id.contains(&filter) {
            continue;
        }
        r.validate()?;
        let to = dir.join("Materials").join(&r.id);
        let thumb = swatches.join(format!("{}.png", r.id));
        let stamp = to.join("maps.json");
        let old = fs::read(&stamp)
            .ok()
            .and_then(|s| serde_json::from_slice::<serde_json::Value>(&s).ok())
            .unwrap_or_default();
        let key = format!("{:x}", Sha256::digest(serde_json::to_vec(r).unwrap()));
        let ready = old["size"] == size
            && old["recipe"] == key
            && thumb.is_file()
            && old["maps"].as_array().is_some_and(|a| {
                a.len() >= 3
                    && a.iter().all(|f| {
                        let Ok(data) = fs::read(to.join(f["file"].as_str().unwrap_or_default()))
                        else {
                            return false;
                        };
                        f["sha256"] == format!("{:x}", Sha256::digest(&data))
                    })
            });
        let mut totals = 0;
        if !ready {
            let files = render(r, size, &to, Some(&thumb))?;
            let mut maps = vec![];
            for file in files {
                let raw = fs::read(to.join(&file)).map_err(|e| e.to_string())?;
                let hash = format!("{:x}", Sha256::digest(&raw));
                totals += raw.len();
                maps.push(serde_json::json!({"file":file,"bytes":raw.len(),"sha256":hash}));
            }
            fs::write(
                &stamp,
                serde_json::to_vec_pretty(
                    &serde_json::json!({"size":size,"recipe":key,"maps":maps}),
                )
                .unwrap(),
            )
            .map_err(|e| e.to_string())?;
        } else {
            totals = old["maps"]
                .as_array()
                .unwrap()
                .iter()
                .filter_map(|f| f["bytes"].as_u64())
                .sum::<u64>() as usize;
        }
        count += 1;
        bytes += totals;
        println!(
            "{} / {}   {}    {:.1} MB    {:.3} GB total   {:.1}s",
            count,
            catalog.len(),
            r.id,
            totals as f64 / 1e6,
            bytes as f64 / 1e9,
            start.elapsed().as_secs_f32()
        );
    }
    if count == 0 {
        return Err("No matching material".into());
    }
    Ok(())
}
