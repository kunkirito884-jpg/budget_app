import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/category_service.dart';

class CategoriesScreen extends StatefulWidget {
  final CategoryService categoryService;

  const CategoriesScreen({super.key, required this.categoryService});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  CategoryType _selectedType = CategoryType.expense;
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addCategory() {
    final name = _controller.text.trim();
    if (name.isEmpty) return;

    widget.categoryService.addCategory(
      Category(name: name, type: _selectedType),
    );

    _controller.clear();
    setState(() {}); // обновляем экран
  }

  @override
  Widget build(BuildContext context) {
    final incomeCategories = widget.categoryService.incomeCategories;
    final expenseCategories = widget.categoryService.expenseCategories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Список категорий
            Expanded(
              child: ListView(
                children: [
                  const Text('Доходы', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ...incomeCategories.map((c) => ListTile(
                        title: Text(c.name),
                        trailing: c.isDefault ? const Text('✓') : null,
                      )),
                  const SizedBox(height: 16),
                  const Text('Расходы', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ...expenseCategories.map((c) => ListTile(
                        title: Text(c.name),
                        trailing: c.isDefault ? const Text('✓') : null,
                      )),
                ],
              ),
            ),

            const Divider(),

            // Форма добавления категории
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Название категории',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<CategoryType>(
                  value: _selectedType,
                  items: CategoryType.values
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e == CategoryType.income ? 'Доход' : 'Расход'),
                          ))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      _selectedType = val!;
                    });
                  },
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addCategory,
                  child: const Text('Добавить'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
