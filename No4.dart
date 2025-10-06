import 'dart:io';
import 'dart:math';

class DSU {
  List<int> parent;
  DSU(int n) : parent = List.generate(n, (i) => i);

  int find(int x) {
    if (parent[x] != x) parent[x] = find(parent[x]);
    return parent[x];
  }

  void union(int a, int b) {
    int pa = find(a);
    int pb = find(b);
    if (pa != pb) parent[pb] = pa;
  }
}

void main() {
  // Input contoh manual
  int N = 4, M = 3, K = 2;
  List<int> B = [10, 12, 20, 25];
  List<int> G = [10, 15, 30];
  List<List<int>> gossip = [
    [1, 2],
    [3, 4],
  ];

  DSU dsu = DSU(N);
  // Proses hubungan gosip
  for (var pair in gossip) {
    dsu.union(pair[0] - 1, pair[1] - 1);
  }

  // Kelompokkan bebek berdasarkan root
  Map<int, List<int>> groups = {};
  for (int i = 0; i < N; i++) {
    int root = dsu.find(i);
    groups.putIfAbsent(root, () => []);
    groups[root]!.add(i);
  }

  int totalKetidakpuasan = 0;

  // Proses tiap group
  groups.forEach((root, members) {
    int minCost = 1 << 30;
    for (int g in G) {
      int cost = 0;
      for (int idx in members) {
        cost += (B[idx] - g).abs();
      }
      minCost = min(minCost, cost);
    }
    totalKetidakpuasan += minCost;
  });

  print("Total ketidakpuasan minimum: $totalKetidakpuasan");
}
