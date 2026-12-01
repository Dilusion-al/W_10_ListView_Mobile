import 'package:flutter/material.dart';

class ExpensesForm extends StatefulWidget {
  const new({super.key});

  @override
  State<ExpensesForm> createState() => _ExpensesFormState();
}

class _ExpensesFormState extends State<ExpensesForm> {
  String title = "";

  TextEditingController amountcontroller = TextEditingController();

  void onCancel() {
    Navigator.pop(context);
  }

  void onAdd() {
    print("Title is $title and amount is ${amountcontroller.text}");
  }

  @override
  void dispose() {
    super.dispose();
    amountcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("Add an expense", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 25),
            TextField(
              onChanged: (value) => setState(() {
                title = value;
              }),
              decoration: InputDecoration(label: Text("Title")),
              maxLength: 30,
            ),

            TextField(
              controller: amountcontroller,
              decoration: InputDecoration(label: Text("Amount")),
              maxLength: 50,
            ),

            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: onCancel, child: Text("CANCEL")),
                ElevatedButton(onPressed: onAdd, child: Text("ADD")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
