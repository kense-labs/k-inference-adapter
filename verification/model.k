import std;
import math;
import inference_adapter from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rs = [0, 1, 2, 4, 5];
    let w = [1.0, 2.0, 3.0, 4.0];
    for ri in 0..5 {
        let rank = rs[ri];
        for a_i in 0..2 {
            let rr = if rank < 1 { 1 } else { rank };
            var b: f64[>..] = [];
            var a: f64[>..] = [];
            for k in 0..(2 * rr) { b.push(1.0); a.push(1.0); }
            let alpha = if a_i == 0 { 0.0 } else { rank * 1.0 };
            let res = inference_adapter::load_adapter(w[..], b[..], a[..], 2, 2, rank, alpha);
            let expected = rank >= 1 && rank <= 4;
            let post = if expected {
                res.rc == 0 && (a_i == 0 && res.delta_norm < 1.0e-12 || a_i == 1 && abs(res.w[0] - (1.0 + rank * 1.0)) < 1.0e-12)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
