namespace graph_dag_core;

import std;

inline fn valid_node(n: i64, u: i64) -> bool {
    return n > 0 && n <= 8 && u >= 0 && u < n;
}
