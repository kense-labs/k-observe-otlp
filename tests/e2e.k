import std;
import observe_otlp from "..";
import net;
import os;

fn main() {
    let av = args();
    if av.len == 3 && av[1] == "flood" {
        let p, ok = parse_int(av[2]); assert(ok);
        let fd = net::connect_tcp("127.0.0.1", p as i32, 1000); assert(fd > 0); defer net::close(fd);
        var chunk: u8[>..] = []; for i in 65536 { chunk.push(88); }
        for i in 17 { if !net::write_all(fd, chunk) { break; } }
        return;
    }
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));
    let body = "{}";
    let response = str("HTTP/1.1 200 OK\r\nContent-Length: ", body.len, "\r\n\r\n", body);
    assert(net::write(peer, response) == response.len);
    var out: u8[>..] = [];
    assert(observe_otlp::export_batch(c, "local", ["x", "a\"b"], 42, 2, out) && out[..] == "{}");
    var req: u8[>..] = []; assert(net::read(peer, req, 4096) > 0 && find(req, "\"timeUnixNano\":\"42\"") >= 0);
    let exe = av[0];
    let cmd = if ends_with(exe, ".k") { str("k\0run\0", exe, "\0--\0flood\0", net::local_port(l), "\0\0") } else { str(exe, "\0flood\0", net::local_port(l), "\0\0") };
    let child = proc_spawn_ex(cmd, "", "", true, "", false, false); assert(child > 0); defer proc_close(child);
    let peer2 = net::accept(l, 2000); assert(peer2 > 0); defer net::close(peer2);
    assert(net::set_timeout(peer2, 2000, 2000));
    var ignored: u8[>..] = [];
    assert(!observe_otlp::export_batch(peer2, "local", ["x"], 42, 1, ignored));
    let _ = proc_wait(child);
    print("E2E OK");
}
