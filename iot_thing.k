namespace iot_thing;

import std;
import .internal.iot_thing_core;

struct ThingDesc {
    ok:               bool = false,
    rc:               i64  = 0,
    device_id:        i64  = 0,
    affordance_count: i64  = 0,
    security_scheme:  i64  = 0,
}

inline fn thing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_device_id_or_security_scheme"; }
    return "thing_has_no_affordances";
}

inline fn describe_device(device_id: i64, sec_scheme: i64, props: i64, actions: i64, events: i64) -> ThingDesc {
    if device_id <= 0 || !iot_thing_core::valid_sec_scheme(sec_scheme) || props < 0 || actions < 0 || events < 0 {
        return ThingDesc { ok: false, rc: 1, .. };
    }
    let total_affordances = props + actions + events;
    if total_affordances <= 0 {
        return ThingDesc { ok: false, rc: 2, .. };
    }
    return ThingDesc { ok: true, rc: 0, device_id: device_id, affordance_count: total_affordances, security_scheme: sec_scheme };
}
