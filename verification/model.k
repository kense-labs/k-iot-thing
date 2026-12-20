import std;
import iot_thing from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let secs:  const i64[2] = [0, 2];
    let props: const i64[4] = [-1, 0, 1, 3];
    let acts:  const i64[2] = [0, 2];
    for si in 0..2 {
        for pi in 0..4 {
            for ai in 0..2 {
                let exp = secs[si] > 0 && props[pi] >= 0 && (props[pi] + acts[ai] > 0);
                let r = iot_thing::describe_device(1, secs[si], props[pi], acts[ai], 0);
                let post = if exp { r.rc == 0 && r.affordance_count == props[pi] + acts[ai] } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
