enum CategoryType { income, expense }

class Category {
  final String name;
  final CategoryType type;
  final bool isDefault;

  Category({
    required this.name,
    required this.type,
    this.isDefault = false,
  });
}

