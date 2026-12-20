import std;
import graph_dag from "..";

fn main() {
    var g = graph_dag::DagGraph { n: 4, .. };
    assert(graph_dag::add_edge(g, 0, 1));
    assert(graph_dag::add_edge(g, 1, 2));
    let r = graph_dag::reachable(g, 0);
    assert(r.ok && r.count == 3 && r.mask == 7);

    let bad = graph_dag::reachable(g, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_dag::dag_diagnostic(bad.rc) == "nonexistent node or invalid graph size");
    print("E2E OK");
}
