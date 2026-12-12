import std;
import digest_fnv from "..";
fn main() {
    var out = str(""); assert(digest_fnv::hash_key("FNV-1a", 32, "abc", out) == 0 && out[..] == "\x0b\xe9\x47\x1a");
    var st = digest_fnv::State { .. }; assert(digest_fnv::init(st, "FNV-1a", 64) == 0);
    assert(digest_fnv::update(st, "foo") == 0 && digest_fnv::fnv_diagnostic(digest_fnv::init(st, "FNV", 32)) == "unsupported algorithm");
    assert(digest_fnv::update(st, "bar") == 0 && digest_fnv::finish(st, out) == 0 && out[4..] == "\xe8\x67\x39\xf7\x71\x41\x94\x85");
    var again = str(""); assert(digest_fnv::hash_key("FNV-1a", 64, "foobar", again) == 0 && out[4..] == again[..]);
    print("E2E OK");
}
