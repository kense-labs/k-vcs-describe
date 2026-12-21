namespace vcs_describe_core;

import std;

inline fn is_short_hex(s: const u8[:]) -> bool {
    if s.len < 4 || s.len > 12 { return false; }
    for i in 0..s.len {
        let b = s[i];
        let ok = (b >= 48 && b <= 57) || (b >= 97 && b <= 102);
        if !ok { return false; }
    }
    return true;
}
