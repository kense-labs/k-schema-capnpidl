namespace schema_capnpidl;

import std;
import .internal.schema_capnpidl_core;

struct CapnpStruct {
    name:          u8[..23] = "",
    field_count:   i64      = 0,
    data_words:    i64      = 0,
    pointer_slots: i64      = 0,
}

fn capnpidl_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "syntax_error"; }
    if rc == 2 { return "non_contiguous_ordinal"; }
    return "unknown_capnp_type";
}

fn generate_struct(idl: const u8[:], out: CapnpStruct&) -> i64 {
    var next = CapnpStruct { .. };
    var in_s = false;
    var closed = false;

    for raw in split(idl, '\n') {
        let line = trim(raw);
        if line.len == 0 || line[0] == 35 { continue; }
        if !in_s {
            if !starts_with(line, "struct ") || !ends_with(line, "{") { return 1; }
            let sn = trim(line[7..line.len - 1]);
            if sn.len == 0 || sn.len > 23 { return 1; }
            next.name = sn;
            in_s = true;
        } else if line == "}" {
            in_s = false;
            closed = true;
            break;
        } else {
            // Syntax: "id @0 :UInt64;"
            let clean = if ends_with(line, ";") { trim(line[..line.len - 1]) } else { line };
            let lhs, t_raw, ok_c = split_once(clean, ':');
            if !ok_c { return 1; }
            let fname, ord_tok, ok_sp = split_once(trim(lhs), ' ');
            if !ok_sp || fname.len == 0 { return 1; }
            let ord, ok_o = schema_capnpidl_core::parse_ordinal(trim(ord_tok));
            if !ok_o { return 1; }
            if ord != next.field_count {
                return 2;
            }
            let ct = trim(t_raw);
            if schema_capnpidl_core::is_pointer_type(ct) {
                next.pointer_slots += 1;
            } else if schema_capnpidl_core::is_data_type(ct) {
                next.data_words += 1;
            } else {
                return 3;
            }
            next.field_count += 1;
        }
    }
    if !closed { return 1; }
    out = next;
    return 0;
}
