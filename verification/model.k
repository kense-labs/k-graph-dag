import std;
import graph_dag from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for e01 in 0..2 {
        for e12 in 0..2 {
            for e20 in 0..2 {
                for src in -1..3 {
                    var g = graph_dag::DagGraph { n: 3, .. };
                    if e01 == 1 { graph_dag::add_edge(g, 0, 1); }
                    if e12 == 1 { graph_dag::add_edge(g, 1, 2); }
                    if e20 == 1 { graph_dag::add_edge(g, 2, 0); }
                    let exp = src >= 0 && src < 3;
                    var wm: i64 = 0;
                    var wc: i64 = 0;
                    if exp {
                        var v0 = src == 0; var v1 = src == 1; var v2 = src == 2;
                        for step in 0..3 {
                            if v0 && e01 == 1 { v1 = true; }
                            if v1 && e12 == 1 { v2 = true; }
                            if v2 && e20 == 1 { v0 = true; }
                        }
                        if v0 { wc += 1; wm = wm | 1; }
                        if v1 { wc += 1; wm = wm | 2; }
                        if v2 { wc += 1; wm = wm | 4; }
                    }
                    let r = graph_dag::reachable(g, src);
                    let post = if exp { r.rc == 0 && r.count == wc && r.mask == wm } else { r.rc > 0 && r.count == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
