namespace inference_adapter;

import std;
import math;
import .internal.inference_adapter_core;

struct MergedWeights {
    ok:         bool    = false,
    rc:         i64     = 0,
    scale:      f64     = 0.0,
    delta_norm: f64     = 0.0,
    w:          f64[16] = [0.0; 16],
}

fn adapter_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid LoRA dimensions or rank (1..4)"; }
    return "base/A/B buffer size mismatch";
}

fn load_adapter(base_w: const f64[:], b_mat: const f64[:], a_mat: const f64[:], m: i64, n: i64, rank: i64, alpha: f64) -> MergedWeights {
    if m < 1 || n < 1 || rank < 1 || m > 4 || n > 4 || rank > 4 {
        return MergedWeights { ok: false, rc: 1, .. };
    }
    if base_w.len != m * n || b_mat.len != m * rank || a_mat.len != rank * n {
        return MergedWeights { ok: false, rc: 2, .. };
    }
    let sc = alpha / (rank * 1.0);
    var out = MergedWeights { ok: true, rc: 0, scale: sc, .. };
    var d2 = 0.0;
    for i in 0..m {
        for j in 0..n {
            let delta = sc * inference_adapter_core::ba_entry(b_mat, a_mat, i, j, rank, n);
            out.w[i * n + j] = base_w[i * n + j] + delta;
            d2 += delta * delta;
        }
    }
    out.delta_norm = sqrt(d2);
    return out;
}
