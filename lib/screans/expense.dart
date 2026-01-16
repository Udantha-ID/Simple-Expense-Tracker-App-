import 'package:flutter/material.dart';
import '../models/expense.dart';

class AddExpenseScreen extends StatefulWidget {
  @override
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {

  final descController = TextEditingController();
  final amountController = TextEditingController();
  // DateTime selectedDate = DateTime.now();
  DateTime selectedDate = DateTime.now();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
          
            children: [
              TextField(
                controller: descController,
                decoration: InputDecoration(labelText: "Description",
                border: OutlineInputBorder(),
                ),
              ),
          
              SizedBox(height: 30),
          
              TextField(
                controller: amountController,
                decoration: InputDecoration(labelText: "Amount",
                border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
          
              SizedBox(height: 20),
          
              ElevatedButton(
                  child: Text("Select Date: ${selectedDate.toString().split(' ')[0]}",
                   ),
                  onPressed: () async {
                  final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2026),
                  lastDate: DateTime.now(),
              );
          
              if (pickedDate != null) {
                  setState(() {
                 selectedDate = pickedDate;
              });
            }
          },
                ),
          SizedBox(height: 20),
          
              ElevatedButton(
                onPressed: () {
                  final expense = Expense(
                    description: descController.text,
                    amount: double.parse(amountController.text),
                    date: selectedDate,
                  );
                  Navigator.pop(context, expense);
                },
                child: Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
