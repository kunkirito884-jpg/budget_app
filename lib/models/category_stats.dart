class CategoryStats {
  double total;
  int count;

  CategoryStats({
    required this.total,
    required this.count,
  });

  double get average => count == 0 ? 0 : total / count;
}