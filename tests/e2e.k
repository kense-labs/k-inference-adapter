import std;
import math;
import inference_adapter from "..";

fn main() {
    let w = [1.0, 0.0, 0.0, 1.0];
    let b = [1.0, 2.0];
    let a = [3.0, 4.0];
    let r = inference_adapter::load_adapter(w[..], b[..], a[..], 2, 2, 1, 2.0);
    assert(r.ok && abs(r.scale - 2.0) < 1.0e-12 && abs(r.w[0] - 7.0) < 1.0e-12 && abs(r.w[3] - 17.0) < 1.0e-12);

    let bad = inference_adapter::load_adapter(w[..], b[..], a[..], 2, 2, 0, 1.0);
    assert(!bad.ok && bad.rc == 1);
    assert(inference_adapter::adapter_diagnostic(bad.rc) == "invalid LoRA dimensions or rank (1..4)");
    print("E2E OK");
}
