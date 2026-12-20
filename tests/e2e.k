import std;
import schema_capnpidl from "..";

fn main() {
    var st = schema_capnpidl::CapnpStruct { .. };
    let idl = "struct Record {\n  id @0 :UInt64;\n  body @1 :Text;\n}";
    assert(schema_capnpidl::generate_struct(idl, st) == 0);
    assert(st.field_count == 2 && st.data_words == 1 && st.pointer_slots == 1);

    // Non-contiguous ordinal @0 then @2 rejected
    let gap = "struct Record {\n  id @0 :UInt64;\n  body @2 :Text;\n}";
    let rc_g = schema_capnpidl::generate_struct(gap, st);
    assert(rc_g == 2 && schema_capnpidl::capnpidl_diagnostic(rc_g) == "non_contiguous_ordinal");
    assert(schema_capnpidl::generate_struct("struct R {\n  a @0 :BogusType;\n}", st) == 3);
    assert(schema_capnpidl::capnpidl_diagnostic(3) == "unknown_capnp_type");
    print("E2E OK");
}
