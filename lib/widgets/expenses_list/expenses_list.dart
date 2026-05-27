import 'package:expense_tracker/model/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({super.key, required this.expenses, required this.onRemove});

  final List<Expense> expenses;
  final void Function(Expense expense) onRemove;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      //listview to automatically populate screen depending on number of expense items
      itemCount: expenses.length,
      //passes the current index of the expense list so the custom widget can populate it's parameters
      // and make changes on the list
      //use a dismissible to make use of dynamic element deletion
      itemBuilder: (ctx, index) => Dismissible(
          key: ValueKey(expenses[index]),
          background: Container(color: Theme.of(context).colorScheme.error.withValues(alpha: 0.75),
          margin: EdgeInsets.symmetric(horizontal: Theme.of(context).cardTheme.margin!.horizontal),
          ),
          onDismissed: (direction){
            onRemove(expenses[index]);
          },
          child: ExpenseItem(expense: expenses[index])),
    );
  }
}
