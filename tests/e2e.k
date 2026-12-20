import std;
import iot_thing from "..";

fn main() {
    let td = iot_thing::describe_device(101, 3, 2, 1, 1);
    assert(td.ok && td.affordance_count == 4 && td.security_scheme == 3);

    let bad = iot_thing::describe_device(101, 3, 0, 0, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(iot_thing::thing_diagnostic(bad.rc) == "thing_has_no_affordances");

    let b1 = iot_thing::describe_device(0, 3, 1, 0, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(iot_thing::thing_diagnostic(0) == "ok");
    assert(iot_thing::thing_diagnostic(1) == "invalid_device_id_or_security_scheme");
    print("E2E OK");
}
