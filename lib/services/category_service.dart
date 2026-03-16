import '../models/category.dart';

class CategoryService {
  final List<Category> _categories = [
    Category(name: 'Зарплата', type: CategoryType.income, isDefault: true),
    Category(name: 'Еда', type: CategoryType.expense, isDefault: true),
    Category(name: 'Транспорт', type: CategoryType.expense, isDefault: true),
    Category(name: 'Развлечения', type: CategoryType.expense, isDefault: true),
  ];

  List<Category> get incomeCategories =>
      _categories.where((c) => c.type == CategoryType.income).toList();

  List<Category> get expenseCategories =>
      _categories.where((c) => c.type == CategoryType.expense).toList();

  void addCategory(Category category) {
    _categories.add(category);
  }
}

