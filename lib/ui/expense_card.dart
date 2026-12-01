import 'package:flutter/material.dart';
import '../model/expense.dart';

const Map<ExpenseType, IconData> categoryIcons = {
  ExpenseType.food: Icons.restaurant,
  ExpenseType.travel: Icons.flight_takeoff,
  ExpenseType.leisure: Icons.movie,
  ExpenseType.work: Icons.laptop_mac,
};

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(categoryIcons[expense.category], color: Colors.black87),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    expense.formattedDate,
                    style: TextStyle(color: Colors.grey[700], fontSize: 13),
                  ),
                ],
              ),
            ),
            Text(
              '${expense.amount.toStringAsFixed(2)} \$',
              style: TextStyle(color: Colors.grey[800], fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
