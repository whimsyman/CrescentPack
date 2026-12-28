use super::{byte, Recipe};
use std::f32::consts::TAU;
pub const PATTERNS: [&str; 24] = [
    "brick", "tile", "panel", "plank", "shingle", "ashlar", "cobble", "basalt", "fissure",
    "pebble", "hex", "scale", "sand", "snow", "slate", "marble", "bark", "linen", "twill",
    "brushed", "grate", "grass", "plaster", "diamond",
];
pub struct Field {
    key: usize,
    seed: u32,
    rows: i32,
    cols: i32,
    wear: f32,
    plants: bool,
    ramp: [[f32; 3]; 3],
    pub metal: f32,
    pub depth: f32,
}
pub struct Pixel {
    pub height: f32,
    pub color: [u8; 3],
    pub rough: u8,
    pub metal: u8,
}
fn sat(x: f32) -> f32 {
    x.clamp(0., 1.)
}
fn mix(a: f32, b: f32, t: f32) -> f32 {
    a + (b - a) * t
}
fn smooth(t: f32) -> f32 {
    t * t * (3. - 2. * t)
}
fn step(a: f32, b: f32, x: f32) -> f32 {
    smooth(sat((x - a) / (b - a)))
}
fn frac(x: f32) -> f32 {
    x - x.floor()
}
fn rand(x: i32, y: i32, s: u32) -> f32 {
    let mut a = (x as u32).wrapping_mul(0x9E3779B9) ^ (y as u32).wrapping_mul(0x85ebca6b) ^ s;
    a = (a ^ (a >> 16)).wrapping_mul(0x7feb352d);
    a = (a ^ (a >> 15)).wrapping_mul(0x846ca68b);
    ((a ^ (a >> 16)) >> 8) as f32 * (1. / 16777216.)
}
// Periodic interpolation in each axis also supports highly anisotropic brushed fibres.
fn noise(u: f32, v: f32, w: i32, h: i32, s: u32) -> f32 {
    let x = u * w as f32;
    let y = v * h as f32;
    let ix = (x.floor() as i32).rem_euclid(w);
    let iy = (y.floor() as i32).rem_euclid(h);
    let jx = if ix == w - 1 { 0 } else { ix + 1 };
    let jy = if iy == h - 1 { 0 } else { iy + 1 };
    let a = smooth(frac(x));
    let b = smooth(frac(y));
    mix(
        mix(rand(ix, iy, s), rand(jx, iy, s), a),
        mix(rand(ix, jy, s), rand(jx, jy, s), a),
        b,
    )
}
fn cell(x: f32, y: f32, w: i32, h: i32, seed: u32, jitter: f32, hex: bool) -> (f32, f32, f32) {
    let (ox, oy) = (x.floor() as i32, y.floor() as i32);
    let (mut d1, mut d2, mut id) = (100f32, 100f32, 0.);
    for j in oy - 1..=oy + 1 {
        let b = j.rem_euclid(h);
        let shift = if hex { 0.5 * (b % 2) as f32 } else { 0. };
        let row = if hex { (x - shift).floor() as i32 } else { ox };
        for i in row - 1..=row + 1 {
            let a = i.rem_euclid(w);
            let dx = x - i as f32 - 0.5 - shift - jitter * (rand(a, b, seed) - 0.5);
            let dy = y - j as f32 - 0.5 - jitter * (rand(a, b, seed ^ 7) - 0.5);
            let ds = dx * dx + dy * dy * if hex { 0.75 } else { 1. };
            if ds < d1 {
                d2 = d1;
                d1 = ds;
                id = rand(a, b, seed ^ 62)
            } else {
                d2 = d2.min(ds)
            }
        }
    }
    (d1.sqrt(), d2.sqrt() - d1.sqrt(), id)
}
impl Field {
    pub fn new(r: &Recipe) -> Self {
        let key = PATTERNS.iter().position(|s| *s == r.pattern).unwrap();
        let wear = match r.finish.as_str() {
            "fresh" => 0.08,
            "weathered" => 0.8,
            _ => 0.56,
        };
        let ramp = r.palette.each_ref().map(|s| {
            [0, 2, 4].map(|i| u8::from_str_radix(&s[i..i + 2], 16).unwrap() as f32 / 255.)
        });
        Self {
            key,
            seed: r.seed,
            rows: 2 * ((r.rows as i32 + 1) / 2),
            cols: r.columns as i32,
            wear,
            plants: r.finish == "overgrown",
            ramp,
            metal: if matches!(key, 2 | 19 | 20 | 23) {
                1.
            } else {
                0.
            },
            depth: match key {
                0 | 4..=9 | 11 => 0.006,
                1..=3 | 10 | 12 | 14 | 16 | 20 | 23 => 0.003,
                15 | 17..=19 => 0.0007,
                _ => 0.0017,
            },
        }
    }
    pub fn sample(&self, u: f32, v: f32, texel: f32) -> Pixel {
        let s = self.seed;
        let n = |w, h, z| noise(u, v, w, h, s ^ z) - 0.5;
        let big = n(4, 4, 52) * 0.62 + n(9, 9, 47) * 0.38;
        let detail = n(27, 27, 3) * 0.54 + n(57, 57, 14) * 0.3 + n(121, 121, 40) * 0.16;
        let grit = n(240, 240, 87) * 0.53 + n(515, 515, 50) * 0.29 + n(1019, 1019, 90) * 0.18;
        let micro = n(2017, 2017, 6) * step(1. / 512., 1. / 2048., texel);
        let w = self.wear;
        let layer = big + 0.58 * detail + 0.25 * grit;
        let chip = step(0.16, 0.39, grit + detail * 0.8) * w;
        let (cols, rows) = (self.cols as f32, self.rows as f32);
        let warp = if matches!(self.key, 0 | 4 | 5 | 6 | 7 | 8 | 9) {
            0.24 * w + 0.04
        } else {
            0.009 * w
        };
        let x = u * cols + warp * layer;
        let y = v * rows + warp * (detail - big + 0.1 * grit);
        // Height, position on the palette, exposed substrate, and dry roughness.
        let (h, t, gap, r) = match self.key {
            0..=5 => {
                let row = y.floor() as i32;
                let (xx, count) = if self.key == 5 {
                    let count = self.cols + (rand(7, row.rem_euclid(self.rows), s) * 4.) as i32;
                    (x * count as f32 / cols, count)
                } else {
                    (x, self.cols)
                };
                let xx = xx
                    + match self.key {
                        0 | 4 => 0.5 * row.rem_euclid(2) as f32,
                        3 | 5 => rand(12, row.rem_euclid(self.rows), s),
                        _ => 0.,
                    };
                let (a, b) = (frac(xx), frac(y));
                let (dx, dy) = ((a - 0.5).abs(), (b - 0.5).abs());
                let id = rand(
                    (xx.floor() as i32).rem_euclid(count),
                    row.rem_euclid(self.rows),
                    s ^ 31,
                );
                let d = ((0.5 - dx) * rows / count as f32).min(0.5 - dy) - 0.032 * chip;
                let g = match self.key {
                    0 => 0.039,
                    1 => 0.016,
                    5 => 0.021,
                    _ => 0.009,
                };
                let bed = step(g, g + 0.026, d);
                let bevel = step(
                    g,
                    g + if self.key == 0 || self.key == 5 {
                        0.093
                    } else {
                        0.045
                    },
                    d,
                );
                let shade = 0.19 + 0.56 * id + 0.28 * layer;
                let edge = 0.2 * (bed - bevel);
                match self.key {
                    1 => (
                        0.37 * bevel + 0.035 * (1. - dx - dy),
                        0.5 + (id - 0.5) * 0.34 + 0.1 * big + edge,
                        1. - bed,
                        0.29,
                    ),
                    2 => {
                        let cut = (0.91 - dx - dy).min(d);
                        let plate = step(0.01, 0.04, cut);
                        let radius = ((dx - 0.398).powi(2) + (dy - 0.398).powi(2)).sqrt();
                        let socket = step(0.05, 0.037, radius);
                        let rivet = step(0.038, 0.027, radius);
                        let line = step(0.009, 0.003, (cut - 0.067).abs());
                        let vent = step(0.3, 0.28, dx)
                            * step(0.1, 0.09, dy)
                            * step(0.19, 0.12, (frac(a * 11.) - 0.5).abs())
                            * step(0.59, 0.6, id);
                        (
                            0.52 * plate - 0.13 * socket + 0.18 * rivet - 0.07 * line - 0.24 * vent,
                            shade + 0.22 * rivet + edge,
                            1. - plate + 0.47 * line + 0.7 * vent,
                            0.38,
                        )
                    }
                    3 => {
                        let knot = (((a - 0.25 - 0.5 * id) * 3.).powi(2)
                            + ((b - 0.52) * 0.77).powi(2))
                        .sqrt();
                        let grain = noise(u, v + 0.0015 * detail + 0.003 * big, 9, 370, s ^ 17);
                        let ring =
                            ((b * 12. + id * 4. + 2. * big + 1.7 * detail + knot * 8.) * TAU).sin();
                        let pin = step(
                            0.028,
                            0.017,
                            (((0.475 - dx) * rows / cols).powi(2) + (dy - 0.27).powi(2)).sqrt(),
                        );
                        let wood =
                            0.23 * grain + 0.072 * ring - 0.27 * step(0.14, 0., knot) - 0.15 * pin;
                        (
                            0.49 * bevel + wood * 0.23 + 0.045 * id,
                            shade + wood - 0.07,
                            1. - bed,
                            0.63,
                        )
                    }
                    4 => {
                        let d = (0.5 - dx).min(
                            (0.57 - ((dx * dx) + (b - 0.44).max(0.).powi(2)).sqrt()).min(1. - b),
                        );
                        let lip = step(0.008, 0.044, d);
                        (lip * (0.22 + 0.51 * b), shade + 0.15 * b, 1. - lip, 0.62)
                    }
                    _ => (
                        bevel * (0.63 + 0.09 * id + 0.12 * detail),
                        shade + edge,
                        1. - bed,
                        0.75,
                    ),
                }
            }
            6..=10 => {
                let (dist, edge, id) = cell(
                    x,
                    y,
                    self.cols,
                    self.rows,
                    s,
                    match self.key {
                        10 => 0.,
                        7 => 0.4,
                        _ => 0.86,
                    },
                    self.key == 10,
                );
                let a = edge - chip * 0.05;
                let slope = step(0.022, if self.key == 10 { 0.074 } else { 0.24 }, a);
                let shell = step(0.009, 0.053, a);
                let col = 0.16 + 0.64 * id + layer * 0.33;
                match self.key {
                    7 => (
                        0.65 * shell + 0.19 * id + 0.1 * detail,
                        col,
                        1. - shell,
                        0.79,
                    ),
                    8 => {
                        let seam = step(0.004, 0.076, a);
                        (
                            0.48 * seam + 0.25 * layer,
                            0.48 + 0.7 * layer + 0.23 * id,
                            1. - seam,
                            0.86,
                        )
                    }
                    9 => {
                        let rock = step(0.42 + id * 0.14, 0.11, dist) * slope;
                        (
                            rock * 0.81,
                            0.49 + (col - 0.5) * slope + 0.26 * detail,
                            1. - step(0.05, 0.31, rock),
                            0.78,
                        )
                    }
                    10 => (
                        0.46 * slope + 0.06 * id,
                        col + 0.15 * (shell - slope),
                        1. - shell,
                        0.42,
                    ),
                    _ => (
                        0.83 * slope * (1. - dist * 0.48) + 0.09 * id,
                        col,
                        1. - shell,
                        0.74,
                    ),
                }
            }
            11 => {
                let mut best = 0.;
                let mut id = 0.;
                for j in 0..=1 {
                    let row = y.floor() as i32 - j;
                    let a = x + 0.5 * row.rem_euclid(2) as f32;
                    let r =
                        ((2. * (frac(a) - 0.5)).powi(2) + ((y - row as f32) / 1.36).powi(2)).sqrt();
                    if r < 1. {
                        best = 1. - r;
                        id = rand(
                            (a.floor() as i32).rem_euclid(self.cols),
                            row.rem_euclid(self.rows),
                            s,
                        );
                    }
                }
                let k = step(0.006, 0.055, best);
                (
                    0.38 * k + 0.4 * best,
                    0.16 + 0.39 * id + 0.32 * best + 0.11 * k,
                    1. - k,
                    0.32,
                )
            }
            12 => {
                let dune = (TAU * (v * rows + 1.34 * big + 0.44 * detail + n(4, 1, 8))).sin();
                (
                    0.4 + 0.18 * dune + 0.42 * layer + 0.13 * grit,
                    0.51 + 0.13 * dune + 0.41 * layer + 0.2 * grit,
                    0.,
                    0.89,
                )
            }
            13 => {
                let drift = n(3, 18, 9) * 0.4 + n(8, 45, 21) * 0.27 + n(11, 82, 97) * 0.1;
                (
                    0.5 + drift + 0.7 * big,
                    0.55 + 0.6 * drift + 0.32 * layer,
                    0.,
                    0.72,
                )
            }
            14 => {
                let ridge = frac(v * rows + 2.4 * big + 0.74 * detail + 0.17 * grit);
                let stratum = step(0., 0.09, ridge) * step(1., 0.78, ridge);
                (
                    0.53 * stratum + 0.29 * layer,
                    0.26 + 0.3 * stratum + 0.21 * ridge + 0.46 * layer,
                    0.3 * (1. - stratum),
                    0.79,
                )
            }
            15 => {
                let wave = (TAU * (u * 2. + v + 2.6 * big + 0.57 * detail + 0.061 * grit))
                    .sin()
                    .abs();
                let line = step(0.18, 0.005, wave);
                (
                    0.5 - 0.032 * line + 0.05 * detail,
                    0.57 + 0.23 * wave + 0.51 * layer - 0.54 * line,
                    0.,
                    0.22,
                )
            }
            16 => {
                let bend = u + 0.031 * big + 0.009 * detail;
                let grain = noise(bend, v, 58, 7, s ^ 98);
                let fibre = noise(bend, v, 320, 23, s ^ 88);
                let bark = step(0.24, 0.56, grain + 0.23 * detail);
                (
                    0.56 * bark + 0.18 * fibre,
                    0.06 + 0.41 * bark + 0.29 * fibre + 0.22 * layer,
                    0.51 * (1. - bark),
                    0.87,
                )
            }
            17 | 18 => {
                let a = u * cols * 8.;
                let b = v * rows * 8.;
                let warp = if self.key == 17 {
                    (a.floor() + b.floor()).rem_euclid(2.) < 1.
                } else {
                    (a.floor() - b.floor()).rem_euclid(4.) < 2.
                };
                let (p, q) = if warp { (a, b) } else { (b, a) };
                let yarn = (std::f32::consts::PI * frac(p)).sin() * (0.8 - 0.2 * (TAU * q).cos());
                (
                    0.46 * yarn,
                    if warp { 0.62 } else { 0.32 } + 0.22 * (yarn - 0.4) + 0.23 * layer,
                    0.,
                    0.85,
                )
            }
            19 => {
                let brush = n(11, 1954, 43) + 0.62 * n(3, 393, 99);
                (
                    0.045 * brush,
                    0.47 + 0.34 * brush + 0.39 * big,
                    0.,
                    0.32 + 0.17 * brush,
                )
            }
            20 | 23 => {
                let (a, b) = (frac(x + y) - 0.5, frac(x - y) - 0.5);
                let d = if self.key == 20 {
                    a.abs().max(b.abs())
                } else {
                    ((a * 2.8).powi(2) + b.powi(2)).sqrt()
                };
                let plate = if self.key == 20 {
                    step(0.33, 0.397, d)
                } else {
                    step(0.44, 0.33, d)
                };
                (
                    0.4 * plate,
                    0.3 + 0.31 * plate + 0.38 * layer,
                    if self.key == 20 { 1. - plate } else { 0. },
                    0.43,
                )
            }
            21 => {
                let blade = noise(u + 0.006 * detail, v, 293, 46, s);
                let cross = noise(u + v, v, 230, 34, s ^ 12);
                let cover = blade.max(cross);
                (
                    0.62 * cover + 0.27 * detail,
                    0.1 + 0.55 * cover + 0.78 * layer,
                    0.,
                    0.82,
                )
            }
            _ => {
                let pit = step(0.24, 0.44, grit - 0.34 * detail);
                (
                    0.4 + 0.22 * detail + 0.12 * grit - 0.17 * pit,
                    0.56 + 0.49 * layer + 0.1 * grit,
                    0.17 * pit,
                    0.8,
                )
            }
        };
        let gap = sat(gap);
        let bloom = if self.plants {
            step(0.19, 0.42, layer + 0.12 * grit + 0.28 * gap + 0.08 * micro)
        } else {
            0.
        };
        let dirt = w * step(0.15, 0.47, -layer + 0.17 * gap + 0.15 * grit);
        let ground = mix(h, 0.14 + 0.11 * grit, gap);
        let height = ground
            + 0.022 * grit
            + 0.006 * micro
            + 0.072 * w * detail
            + 0.024 * chip
            + bloom * (0.08 + 0.07 * grit);
        let tone = sat(t + grit * (0.12 + 0.24 * w) + micro * 0.052 + 0.1 * chip);
        let color = [0, 1, 2].map(|k| {
            let base = mix(
                mix(self.ramp[0][k], self.ramp[1][k], sat(tone * 2.)),
                self.ramp[2][k],
                sat(2. * tone - 1.),
            );
            let bed = 0.53 * self.ramp[0][k] + 0.066 + 0.064 * grit;
            let c = mix(base, bed, gap) * (1. - 0.26 * dirt);
            let patina = if self.metal > 0. {
                [0.12, 0.41, 0.36]
            } else {
                [0.28, 0.39, 0.16]
            };
            byte(mix(
                c,
                patina[k] * (0.92 + 0.66 * grit + 0.5 * big + 0.14 * micro),
                bloom,
            ))
        });
        Pixel {
            height,
            color,
            rough: byte(mix(
                r + 0.2 * grit + 0.13 * detail + 0.16 * dirt,
                0.92,
                sat(gap + bloom),
            )),
            metal: byte(self.metal * (1. - sat(gap + bloom + chip + dirt))),
        }
    }
}
#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn all_surfaces_wrap() {
        for (k, pat) in PATTERNS.iter().enumerate() {
            let f = Field {
                key: k,
                seed: 100,
                rows: 8,
                cols: 5,
                wear: 0.7,
                plants: true,
                ramp: [[0.3; 3]; 3],
                depth: 0.1,
                metal: 0.,
            };
            for i in 0..257 {
                let x = i as f32 / 257.;
                for (u, v) in [((x, 0.), (x, 1.)), ((0., x), (1., x))] {
                    let a = f.sample(u.0, u.1, 1. / 4096.);
                    let b = f.sample(v.0, v.1, 1. / 4096.);
                    assert!(
                        (a.height - b.height).abs() < 0.003
                            && a.color.iter().zip(b.color).all(|(a, b)| a.abs_diff(b) < 3),
                        "{pat} {u:?} {} vs {}",
                        a.height,
                        b.height
                    );
                }
            }
        }
    }
}
