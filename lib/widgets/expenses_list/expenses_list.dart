import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.registeredExpenses,
    required this.removeExpense,
  });

  final List<Expense> registeredExpenses;
  final void Function(Expense expense) removeExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: registeredExpenses.length,
      itemBuilder: (ctx, index) => Dismissible(
        key: ValueKey(registeredExpenses[index]),
        direction: DismissDirection.endToStart,
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(48, 232, 5, 5),
                const Color.fromARGB(207, 219, 25, 4),
              ],
            ),
          ),
          alignment: Alignment.centerRight,
          margin: Theme.of(context).cardTheme.margin,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        onDismissed: (direction) {
          removeExpense(registeredExpenses[index]);
        },
        child: ExpenseItem(registeredExpenses[index]),
      ),
    );
  }
}
