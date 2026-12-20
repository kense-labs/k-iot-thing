import std;
import iot_thing from "..";

fn main() {
    let td = iot_thing::describe_device(101, 3, 2, 1, 1);
    assert(td.ok && td.affordance_count == 4 && td.security_scheme == 3);

    let bad = iot_thing::describe_device(101, 3, 0, 0, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(iot_thing::thing_diagnostic(bad.rc) == "thing_has_no_affordances");
    print("E2E OK");
}
