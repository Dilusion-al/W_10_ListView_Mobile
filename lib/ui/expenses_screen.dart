import 'package:flutter/material.dart';
import 'package:layout_practice/ui/expense_form.dart';
import '../model/expense.dart';
import 'expense_card.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _allExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.leisure,
    ),
    Expense(
      title: 'Salad',
      amount: 15.69,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.food,
    ),
    Expense(
      title: 'Guitar',
      amount: 22.69,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.work,
    ),
  ];

  void onAdd() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
       builder: (context) => const ExpensesForm(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onAdd, icon: Icon(Icons.add)),
        ],
        title: const Text('Ronan-The-Best Expenses App'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _allExpenses.length,
        itemBuilder: (context, index) => ExpenseCard(
          expense: _allExpenses[index],
        ),
      ),
    );
  }
}
