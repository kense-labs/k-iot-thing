namespace iot_thing_core;

import std;

inline fn valid_sec_scheme(s: i64) -> bool {
    return s >= 1 && s <= 3; // 1=psk, 2=bearer, 3=cert
}
