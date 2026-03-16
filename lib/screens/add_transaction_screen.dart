import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/transaction.dart';
import '../services/category_service.dart';
import '../services/transaction_service.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionService transactionService;
  final CategoryService categoryService;

  const AddTransactionScreen({
    super.key,
    required this.transactionService,
    required this.categoryService,
  });

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  double? _amount;
  CategoryType _type = CategoryType.expense;
  Category? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final categories = _type == CategoryType.income
        ? widget.categoryService.incomeCategories
        : widget.categoryService.expenseCategories;

    return Scaffold(
      appBar: AppBar(title: const Text('Добавить транзакцию')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Ввод суммы
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Сумма',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Введите сумму';
                  if (double.tryParse(value) == null) return 'Некорректное число';
                  return null;
                },
                onSaved: (value) => _amount = double.parse(value!),
              ),
              const SizedBox(height: 16),

              // Тип: доход или расход
              DropdownButtonFormField<CategoryType>(
                value: _type,
                decoration: const InputDecoration(
                  labelText: 'Тип',
                  border: OutlineInputBorder(),
                ),
                items: CategoryType.values
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e == CategoryType.income ? 'Доход' : 'Расход'),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _type = val!;
                    _selectedCategory = null;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Выбор категории
              DropdownButtonFormField<Category>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Категория',
                  border: OutlineInputBorder(),
                ),
                items: categories
                    .map((c) => DropdownMenuItem(
                          value: c,
                          child: Text(c.name),
                        ))
                    .toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
                validator: (val) => val == null ? 'Выберите категорию' : null,
              ),
              const SizedBox(height: 24),

              // Кнопка Сохранить
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    widget.transactionService.addTransaction(
                      FinanceTransaction(
                        amount: _amount!,
                        category: _selectedCategory!,
                        date: DateTime.now(),
                      ),
                    );
                    Navigator.pop(context); // возвращаемся на HomeScreen
                  }
                },
                child: const Text('Сохранить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
