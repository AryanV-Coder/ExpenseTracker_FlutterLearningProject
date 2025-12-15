import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.addExpense});

  final void Function(Expense expense) addExpense;
  
  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense>{
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime now = DateTime.now();
  DateTime? _selectedDate;
  Category? _selectedCategory = Category.leisure;

  void expenseDatePicker() async {
    final firstDate = DateTime(now.year-1,now.month,now.day);
    final lastdate = DateTime(now.year+1,now.month,now.day);
  
    final pickedDate = await showDatePicker(
      context: context, 
      initialDate: now,
      firstDate: firstDate, 
      lastDate: lastdate
    );

    setState(() {
      _selectedDate = pickedDate;
      now = pickedDate == null ? DateTime.now() : pickedDate;
    });
  }

  void _saveExpense(){
    final enteredAmount = double.tryParse(_amountController.text);
    final invalidAmount  = enteredAmount == null || enteredAmount <=0;
    if (_titleController.text.trim().isEmpty || invalidAmount || _selectedDate == null){
      // showCupertinoDialog(context: context,
      //   builder:(ctx){
      //     return CupertinoAlertDialog(
      //       title: Text("Invalid Input !!"),
      //       content: Text("Please make sure a valid title, amount, date and category was entered."),
      //       actions: [
      //         TextButton(
      //           onPressed: (){
      //             Navigator.pop(ctx);
      //           },
      //           child: Text("Okay")
      //         ),
      //       ],
      //     );
      //   });
      showDialog(
        context: context,
        builder:(ctx){
          return AlertDialog(
            title: Text("Invalid Input !!"),
            content: Text("Please make sure a valid title, amount, date and category was entered."),
            actions: [
              TextButton(
                onPressed: (){
                  Navigator.pop(ctx);
                },
                child: Text("Okay")
              ),
            ],
          );
        }
      );
      return;
    }

    Navigator.pop(context);

    widget.addExpense(
      Expense(
        title: _titleController.text,
        amount: double.parse(_amountController.text),
        date: _selectedDate!,
        category: _selectedCategory!,
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;

    return SizedBox(
      height: double.infinity,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20,20,20,keyboardSpace+20),
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                maxLength: 50,
                decoration: InputDecoration(
                  label: Text("Title"),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        label: Text("Amount"),
                        prefixText: "₹ ",
                      ),
                    ),
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Text(
                        _selectedDate == null
                            ? "No date selected"
                            : formatter.format(_selectedDate!),
                      ),
                      IconButton(
                        onPressed: expenseDatePicker,
                        icon: Icon(Icons.calendar_month),
                      ),
                    ],
                  ),
                ],
              ),
             
              SizedBox(height: 15,),
              Row(
                children: [
                  DropdownButton(
                    value: _selectedCategory,
                    items: Category.values.map((category){
                      return DropdownMenuItem(
                        value: category,
                        child: Text(category.name.toUpperCase())
                      );
                    }).toList(),
                    onChanged: (value){
                      if (value == null){
                        return;
                      }
                      setState(() {
                        _selectedCategory = value;
                      });
                    },
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: (){
                      Navigator.pop(context);
                    }, 
                    child: Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: _saveExpense, 
                    child: Text("Save Expense"),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}