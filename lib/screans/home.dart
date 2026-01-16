import 'package:flutter/material.dart';
import 'package:technical_app/screans/expense.dart';
import '../models/expense.dart';

class HomeScrean extends StatefulWidget {
  const HomeScrean({super.key});

  @override
  _HomeScreanState createState() => _HomeScreanState();
}

class _HomeScreanState extends State<HomeScrean> {
  List<Expense> expenses = [];

  double get totalAmount {
    return expenses.fold(0, (sum, item) => sum + item.amount);
  }

  void addExpense(Expense expense) {
    setState(() {
      expenses.add(expense);
    });
  }

  void deleteExpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Expense Tracker"),
      
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            //Calculate the total amount spent
            child: Text(
              "Total Spent: Rs. ${totalAmount.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(

            child: ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final expense = expenses[index];

                return Dismissible(
                  key: Key(expense.description + index.toString()),
                   onDismissed: (_) => deleteExpense(index),
                  child: ListTile(
                    title: Text(expense.description),
                    subtitle: Text(
                      expense.date.toString().split(' ')[0],
                    ),
                    trailing: Text("Rs. ${expense.amount.toStringAsFixed(2)}"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final newExpense = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddExpenseScreen()),
          );
          if (newExpense != null) addExpense(newExpense);
        },
      ),
    );
  }
}
