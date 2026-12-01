import 'package:uuid/uuid.dart';

final idGenerator = Uuid();

enum ExpenseType {
  food,
  travel,
  leisure,
  work
}

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseType category;

  Expense({ 

    required this.title, 
    required this.amount, 
    required this.date, 
    required this.category}) : id = idGenerator.v4(); 
}
