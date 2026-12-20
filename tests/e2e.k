import std;
import vcs_describe from "..";

fn main() {
    let exact = vcs_describe::describe_commit("v0.1.0", 0, "abcd123", false);
    assert(exact.ok && exact.exact_tag && exact.text[..] == "v0.1.0");

    let ahead = vcs_describe::describe_commit("v0.1.0", 3, "abcd123", true);
    assert(ahead.ok && !ahead.exact_tag && ahead.text[..] == "v0.1.0-3-gabcd123-dirty");

    let bad = vcs_describe::describe_commit("v0.1.0", 1, "xyz", false);
    assert(!bad.ok && bad.rc == 2);
    assert(vcs_describe::describe_diagnostic(bad.rc) == "invalid_short_commit_hash");
    assert(vcs_describe::describe_diagnostic(99) == "unknown_error");
    let e1 = vcs_describe::describe_commit("", 0, "abcd123", false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
