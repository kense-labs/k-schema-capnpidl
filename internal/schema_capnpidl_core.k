namespace schema_capnpidl_core;

import std;

inline fn parse_ordinal(tok: const u8[:]) -> i64, bool {
    if tok.len < 2 || tok[0] != 64 { return -1, false; }
    var acc: i64 = 0;
    for i in 1..tok.len {
        if tok[i] < 48 || tok[i] > 57 { return -1, false; }
        acc = acc * 10 + (tok[i] as i64 - 48);
    }
    return acc, true;
}

inline fn is_pointer_type(t: const u8[:]) -> bool {
    return t == "Text" || t == "Data";
}

inline fn is_data_type(t: const u8[:]) -> bool {
    return t == "Bool" || t == "Int32" || t == "Int64" || t == "UInt64";
}
