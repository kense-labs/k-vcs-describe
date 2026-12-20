import std;
import vcs_describe from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dist in -1..3 {
        for si in 0..2 {
            for dr_i in 0..2 {
                let sha = if si == 0 { "deadbeef" } else { "zzzz" };
                let dr = dr_i == 1;
                let exp = dist >= 0 && si == 0;
                let r = vcs_describe::describe_commit("v1.0", dist, sha, dr);
                let post = if exp {
                    r.rc == 0 && r.exact_tag == (dist == 0 && !dr) && (if dist > 0 { r.text.len > 10 } else if dr { r.text[..] == "v1.0-dirty" } else { r.text[..] == "v1.0" })
                } else {
                    r.rc > 0 && r.text.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
