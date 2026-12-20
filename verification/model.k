import std;
import schema_capnpidl from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ord0 in 2 {
        for ord1 in 3 {
            for t_ok in 2 {
                for closed in 2 {
                    var s = str("struct P {\n  a @");
                    s.push((48 + ord0) as! u8);
                    s.append(" :");
                    s.append(if t_ok == 1 { "Int64;\n" } else { "Weird;\n" });
                    s.append("  b @");
                    s.push((48 + ord1) as! u8);
                    s.append(" :Text;\n");
                    if closed == 1 { s.append("}"); }
                    let expected = ord0 == 0 && ord1 == 1 && t_ok == 1 && closed == 1;
                    var st = schema_capnpidl::CapnpStruct { .. };
                    let rc = schema_capnpidl::generate_struct(s[..], st);
                    let actual = rc == 0;
                    let post = if expected {
                        st.field_count == 2 && st.data_words == 1 && st.pointer_slots == 1
                    } else {
                        st.field_count == 0 && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
}
