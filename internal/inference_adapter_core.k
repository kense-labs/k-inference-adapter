namespace inference_adapter_core;

import std;
import math;

fn ba_entry(b: const f64[:], a: const f64[:], i: i64, j: i64, rank: i64, n: i64) -> f64 {
    var s = 0.0;
    for k in 0..rank { s += b[i * rank + k] * a[k * n + j]; }
    return s;
}
