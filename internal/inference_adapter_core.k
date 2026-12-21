namespace inference_adapter_core;

import std;
import math;

inline fn ba_entry(b: const f64[16]&, a: const f64[16]&, i: i64, j: i64, rank: i64, n: i64) -> f64 {
    let ir = i * rank;
    var s = 0.0;
    for k in 0..rank { s += b[(ir + k) & 15] * a[(k * n + j) & 15]; }
    return s;
}
