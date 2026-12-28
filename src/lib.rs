//! Original periodic surface generator. All lengths are fractions of one tile.
//! Sample the same field for colour, normals and roughness to keep details registered.
mod patterns;
use patterns::*;
use rayon::prelude::*;
use serde::{Deserialize, Serialize};
use std::{fs, io::BufWriter, path::Path};
type R<T> = Result<T, String>;

#[derive(Deserialize, Serialize, Clone, Debug)]
#[serde(deny_unknown_fields)]
pub struct Recipe {
    pub id: String,
    pub name: String,
    pub family: String,
    pub palette: [String; 3],
    pub pattern: String,
    pub finish: String,
    pub base: String,
    pub seed: u32,
    pub columns: u32,
    pub rows: u32,
    pub studs: u32,
}
impl Recipe {
    pub fn validate(&self) -> R<()> {
        if self.id.is_empty()
            || self.id.len() > 80
            || !self
                .id
                .bytes()
                .all(|b| b.is_ascii_alphanumeric() || b == b'-')
            || !(1..=48).contains(&self.rows)
            || !(1..=48).contains(&self.columns)
            || !(1..=100).contains(&self.studs)
            || !PATTERNS.contains(&self.pattern.as_str())
            || !["fresh", "weathered", "overgrown"].contains(&self.finish.as_str())
            || self
                .palette
                .iter()
                .any(|s| s.len() != 6 || !s.bytes().all(|b| b.is_ascii_hexdigit()))
        {
            return Err("Invalid surface recipe".into());
        }
        Ok(())
    }
}

fn save(path: &Path, w: usize, channels: usize, buf: &[u8]) -> R<()> {
    let tmp = path.with_extension("png.part");
    let file = fs::File::create(&tmp).map_err(|e| e.to_string())?;
    let mut enc = png::Encoder::new(BufWriter::new(file), w as _, w as _);
    enc.set_color(if channels == 3 {
        png::ColorType::Rgb
    } else {
        png::ColorType::Grayscale
    });
    enc.set_compression(png::Compression::Fast);
    enc.set_filter(png::Filter::Paeth);
    let mut writer = enc.write_header().map_err(|e| e.to_string())?;
    writer.write_image_data(buf).map_err(|e| e.to_string())?;
    writer.finish().map_err(|e| e.to_string())?;
    fs::rename(&tmp, path).map_err(|e| e.to_string())
}
fn byte(v: f32) -> u8 {
    (v * 255. + 0.5) as u8
}
pub fn render(recipe: &Recipe, size: usize, dir: &Path, swatch: Option<&Path>) -> R<Vec<String>> {
    recipe.validate()?;
    if ![256, 512, 1024, 2048, 4096].contains(&size) {
        return Err("Use a power of two from 256 to 4096".into());
    }
    fs::create_dir_all(dir).map_err(|e| e.to_string())?;
    let field = Field::new(recipe);
    let count = size * size;
    let inv = 1. / size as f32;
    let pixels: Vec<_> = (0..count)
        .into_par_iter()
        .map(|i| {
            field.sample(
                ((i % size) as f32 + 0.5) * inv,
                ((i / size) as f32 + 0.5) * inv,
                inv,
            )
        })
        .collect();
    let mut colour = vec![0u8; count * 3];
    let mut normals = vec![0u8; count * 3];
    let mut roughness = vec![0u8; count];
    let mut metallic = vec![0u8; count];
    let m = size - 1;
    let depth = field.depth * size as f32;
    colour
        .par_chunks_mut(3 * size)
        .zip(normals.par_chunks_mut(3 * size))
        .zip(roughness.par_chunks_mut(size))
        .zip(metallic.par_chunks_mut(size))
        .enumerate()
        .for_each(|(y, (((rgb, n), r), mt))| {
            let row = y * size;
            for x in 0..size {
                let p = &pixels[row + x];
                let dx = (pixels[row + ((x + m) & m)].height - pixels[row + ((x + 1) & m)].height)
                    * depth;
                let dy = (pixels[((y + 1) & m) * size + x].height
                    - pixels[((y + m) & m) * size + x].height)
                    * depth;
                let inv_len = 0.5 / (dx * dx + dy * dy + 1.).sqrt();
                let i = 3 * x;
                n[i] = byte(0.5 + dx * inv_len);
                n[i + 1] = byte(0.5 + dy * inv_len);
                n[i + 2] = byte(0.5 + inv_len);
                rgb[i..i + 3].copy_from_slice(&p.color);
                r[x] = p.rough;
                mt[x] = p.metal;
            }
        });
    drop(pixels);
    let mut maps = vec![
        ("Color.png", 3, &colour),
        ("NormalGL.png", 3, &normals),
        ("Roughness.png", 1, &roughness),
    ];
    if field.metal > 0. {
        maps.push(("Metalness.png", 1, &metallic));
    }
    maps.par_iter()
        .try_for_each(|(name, c, bytes)| save(&dir.join(name), size, *c, bytes))?;
    if let Some(path) = swatch {
        let side = 192;
        let mut preview = vec![0u8; side * side * 3];
        preview.par_chunks_mut(3).enumerate().for_each(|(i, p)| {
            let (x, y) = (i % side, i / side);
            let mut total = [0.; 3];
            let mut hits = 0.;
            for b in y * size / side..(y + 1) * size / side {
                for a in x * size / side..(x + 1) * size / side {
                    let j = b * size + a;
                    let [nx, ny, nz] = [0, 1, 2].map(|k| normals[j * 3 + k] as f32 / 127.5 - 1.);
                    let r = roughness[j] as f32 / 255.;
                    let mt = metallic[j] as f32 / 255.;
                    let light = 0.42 + 0.83 * (0.66 * nz + 0.57 * ny - 0.49 * nx).max(0.);
                    let glint = (0.907 * nz + 0.30 * ny - 0.29 * nx)
                        .clamp(0., 1.)
                        .powf(6. + (1. - r) * 48.)
                        * (1. - r)
                        * (0.18 + 0.28 * mt);
                    for k in 0..3 {
                        total[k] += colour[3 * j + k] as f32 * light + 255. * glint;
                    }
                    hits += 1.;
                }
            }
            for k in 0..3 {
                p[k] = (total[k] / hits + 0.5) as u8;
            }
        });
        save(path, side, 3, &preview)?;
    }
    Ok(maps
        .into_iter()
        .map(|(name, _, _)| name.to_owned())
        .collect())
}
