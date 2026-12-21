namespace graph_dag;

import std;
import .internal.graph_dag_core;

struct DagGraph {
    n:   i64      = 0,
    adj: bool[64] = [false; 64],
}

struct ReachResult {
    ok:    bool = false,
    rc:    i64  = 0,
    count: i64  = 0,
    mask:  i64  = 0,
}

inline fn dag_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "nonexistent node or invalid graph size";
}

inline fn add_edge(g: DagGraph&, u: i64, v: i64) -> bool {
    if !graph_dag_core::valid_node(g.n, u) || !graph_dag_core::valid_node(g.n, v) { return false; }
    g.adj[u * 8 + v] = true;
    return true;
}

inline fn reachable(g: DagGraph&, src: i64) -> ReachResult {
    if !graph_dag_core::valid_node(g.n, src) {
        return ReachResult { ok: false, rc: 1, count: 0, mask: 0 };
    }
    var vis:  bool[8] = [false; 8];
    var q:    i64[8]  = [0; 8];
    var head: i64     = 0;
    var tail: i64     = 0;
    vis[(src) & 7] = true;
    q[(tail) & 7] = src;
    tail += 1;
    var cnt:  i64 = 0;
    var mask: i64 = 0;
    while head < tail {
        let u = q[(head) & 7];
        head += 1;
        cnt += 1;
        mask = mask | (1 << u);
        for v in 0..g.n {
            if !vis[v] && g.adj[u * 8 + v] {
                vis[(v) & 7] = true;
                q[(tail) & 7] = v;
                tail += 1;
            }
        }
    }
    return ReachResult { ok: true, rc: 0, count: cnt, mask: mask };
}
