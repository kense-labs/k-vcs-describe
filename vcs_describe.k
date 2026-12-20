namespace vcs_describe;

import std;
import .internal.vcs_describe_core;

struct DescribeOut {
    ok:        bool     = false,
    rc:        i64      = 0,
    exact_tag: bool     = false,
    text:      u8[..63] = "",
}

fn describe_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_tag_or_distance"; }
    if rc == 2 { return "invalid_short_commit_hash"; }
    return "unknown_error";
}

fn describe_commit(tag: const u8[:], distance: i64, short_sha: const u8[:], dirty: bool) -> DescribeOut {
    if tag.len == 0 || tag.len > 24 || distance < 0 {
        return DescribeOut { ok: false, rc: 1, .. };
    }
    if !vcs_describe_core::is_short_hex(short_sha) {
        return DescribeOut { ok: false, rc: 2, .. };
    }
    var buf: u8[>..] = [];
    buf.append(tag);
    if distance > 0 {
        buf.push(45);
        buf.append(str(distance)[..]);
        buf.append("-g");
        buf.append(short_sha);
    }
    if dirty {
        buf.append("-dirty");
    }
    var out = DescribeOut { ok: true, rc: 0, exact_tag: distance == 0 && !dirty, .. };
    out.text = buf[..];
    return out;
}
