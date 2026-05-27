import 'dart:math';

import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

//method used to format the date is passed to a variable
final formatter = DateFormat.yMd();

final uuid = Uuid();

//using enum to instantiate a custom data type for categories to prevent misspelling of categories
enum Category { food, travel, leisure, work }

const categoryIcons = {
  Category.food: Icons.lunch_dining,
  Category.travel: Icons.flight_takeoff,
  Category.leisure: Icons.movie,
  Category.work: Icons.work,
};

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid
           .v4(); //creates an id whenever the expense class is instantiated (called)

  final String title;
  final double amount;
  final String id;
  final DateTime date;
  final Category category;

  //using a getter to access the date variable and format it
  String get formattedDate {
    return formatter.format(date);
  }
}

// A class for making buckets for each expense
class ExpenseBucket {
  ExpenseBucket({required this.category, required this.expenses});

  //defining a named custom constructor function. E.g of constructor functions: egdeinstets.symmetric


  ExpenseBucket.forCategory(List<Expense> allExpenses, this.category)
    : expenses = allExpenses
          .where((expense) => expense.category == category)
          .toList();

  //a category data member for giving each bucket a category
  final Category category;

  //an expense data member for getting the individual expenses of each bucket category
  final List<Expense> expenses;

  //getter to sum up all the expenses in each category
  double get totalExpenses {
    double sum = 0;

    //use a for in loop to add all the individual expenses
    for (final expense in expenses) {
      sum += expense.amount;
    }
    return sum;
  }
}
