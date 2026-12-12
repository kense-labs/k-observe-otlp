import json;
import std;
import observe_otlp from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 32 { var b: u8[>..] = []; let ok = observe_otlp::encode(["one", "two", "three"], i / 8 - 1, i % 8, b);
        var r = json::reader(b); json::skip(r);
        law(i, i >= 8 && i % 8 >= 3, ok, if ok { json::finish(r) && find(b, "three") >= 0 } else { b.len == 0 }); }
}
