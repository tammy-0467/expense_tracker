import 'package:flutter/material.dart';

import '../model/expense.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<NewExpense> createState() => _NewExpenseState();
}

class _NewExpenseState extends State<NewExpense> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.leisure;

  // a function used to set up a date picker
  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: now,
      initialDate: now,
    );

    setState(() {
      _selectedDate = pickedDate;
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  //function for submitting expenses
  void _submitExpenseData() {
    //convert the amount entered by the user to a string
    final enteredAmount = double.tryParse(_amountController.text);
    //check if the value is empty or less than 0 and assign the value to a variable
    final amountIsInvalid = enteredAmount == null || enteredAmount <= 0;
    //check if the title, amount, or date entered are empty
    if (_titleController.text.trim().isEmpty ||
        amountIsInvalid ||
        _selectedDate == null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Invalid input"),
          content: Text(
            "Please make sure a valid, title, amount, date and category was entered",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Okay'),
            ),
          ],
        ),
      );
      return;
    }

    //pass the values entered in the fields to the class so it can be saved
    widget.onAddExpense(
      Expense(
        title: _titleController.text,
        amount: enteredAmount,
        date: _selectedDate!,
        category: _selectedCategory,
      ),
    );
    //close the dialog as soon as the data is saved
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    //
    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;

    //Sizedbox to ensure the modal sheet takes the entire screen,
    // singlechildscrollview to prevent overflow bugs
    return LayoutBuilder(builder: (ctx, constraints){
      final width = constraints.maxWidth;
      print(constraints.maxWidth);
      return SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, keyboardSpace + 16),
            child: Column(
              children: [
                if (width >= 600)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Expanded(
                      child: TextField(
                        controller: _titleController,
                        maxLength: 50,
                        decoration: InputDecoration(label: Text("Title")),
                      ),
                    ),
                    SizedBox(width: 24,),
                    Expanded(
                      child: TextField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          label: Text("Amount"),
                          prefixText: '\$',
                        ),
                      ),
                    ),
                  ],)
                else
                TextField(
                  controller: _titleController,
                  maxLength: 50,
                  decoration: InputDecoration(label: Text("Title")),
                ),
                if (width >= 600)
                  Row(children: [
                    DropdownButton(
                      value: _selectedCategory,
                      //the items within the dropdown should be the ALL the values of the category enum
                      items: Category.values
                          .map(
                        //converting the enum to a list
                            (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category.name.toUpperCase()),
                        ),
                      )
                          .toList(),
                      //we defined the default value of the enum as leisure, if the value is changed, change it to the new value
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                    ),
                    SizedBox(width: 24,),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            _selectedDate == null
                                ? "No date selected"
                            //format the selected date to something readable
                                : formatter.format(_selectedDate!),
                          ),
                          IconButton(
                            onPressed: _presentDatePicker,
                            icon: Icon(Icons.calendar_month),
                          ),
                        ],
                      ),
                    ),
                  ],)
                else
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          label: Text("Amount"),
                          prefixText: '\$',
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            _selectedDate == null
                                ? "No date selected"
                            //format the selected date to something readable
                                : formatter.format(_selectedDate!),
                          ),
                          IconButton(
                            onPressed: _presentDatePicker,
                            icon: Icon(Icons.calendar_month),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                if(width>= 600)
                  Row(
                    children: [
                      Spacer(),
                      ElevatedButton(
                        onPressed: _submitExpenseData,
                        child: Text("Save Expense"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),
                    ],
                  )
                else
                Row(
                  children: [
                    DropdownButton(
                      value: _selectedCategory,
                      //the items within the dropdown should be the ALL the values of the category enum
                      items: Category.values
                          .map(
                        //converting the enum to a list
                            (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category.name.toUpperCase()),
                        ),
                      )
                          .toList(),
                      //we defined the default value of the enum as leisure, if the value is changed, change it to the new value
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: _submitExpenseData,
                      child: Text("Save Expense"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("Cancel"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });


  }
}
