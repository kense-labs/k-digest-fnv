namespace digest_fnv;
import std;
struct State { bytes: u8[128] = [0; 128], size: i64 = 0, shift: i64 = 0, factor: i64 = 0, alternate: bool = false }
fn fnv_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "unsupported algorithm"; } if rc == 2 { return "unsupported width"; } return "inactive context"; }
// Multiply by the sparse FNV prime modulo 2^bits, least significant byte first.
fn step(st: State&, byte: u8) {
    if st.alternate { st.bytes[0] ^= byte; }
    var carry = 0; var result: u8[128];
    for j in st.size {
        var v = carry + st.factor * st.bytes[j];
        if j >= st.shift { v += st.bytes[j - st.shift]; }
        result[j] = (v & 255) as u8; carry = v >> 8;
    }
    for j in st.size { st.bytes[j] = result[j]; }
    if !st.alternate { st.bytes[0] ^= byte; }
}
fn init(st: State&, algorithm: const u8[:], bits: i64) -> i64 {
    if algorithm != "FNV-1" && algorithm != "FNV-1a" && algorithm != "FNV-0" { return 1; }
    let widths = [32, 64, 128, 256, 512, 1024]; let shifts = [3, 5, 11, 21, 43, 85]; let factors = [403, 435, 315, 355, 343, 397];
    for w, i in widths {
        if w == bits {
            st = State { size: w / 8, shift: shifts[i], factor: factors[i], .. };
            if algorithm != "FNV-0" { for c in "chongo <Landon Curt Noll> /\\../\\" { step(st, c); } }
            st.alternate = algorithm == "FNV-1a"; return 0;
        }
    }
    return 2;
}
fn update(st: State&, data: const u8[:]) -> i64 { if st.size == 0 { return 3; } for c in data { step(st, c); } return 0; }
fn finish(st: const State&, out: u8[>..]&) -> i64 { if st.size == 0 { return 3; } out.append(st.bytes[0..st.size]); return 0; }
fn hash_key(algorithm: const u8[:], bits: i64, s: const u8[:], out: u8[>..]&) -> i64 {
    var st = State { .. }; let rc = init(st, algorithm, bits); if rc != 0 { return rc; } update(st, s); return finish(st, out);
}
