import 'package:flutter/material.dart';

class ExpensesForm extends StatelessWidget {
  const ExpensesForm({super.key});

  void onCancel(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const Text(
            "Add an expense",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                //Instead of navigator.pop (Either)
                onPressed: () => onCancel(context),
                child: const Text("Delete"),
              ),
              ElevatedButton(
                //navigator.pop (Either)
                onPressed: () => Navigator.pop(context),
                child: const Text("Add"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}