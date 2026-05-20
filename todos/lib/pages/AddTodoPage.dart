import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todos/models/todos/create_todo_model.dart';
import 'package:todos/pages/utils/routes.dart';
import 'package:todos/services/api/todos_services.dart';

class AddTodoPage extends StatefulWidget {
  const AddTodoPage({super.key});

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  final GlobalKey<FormState> formKey = GlobalKey();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Todo"),
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(CupertinoIcons.back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  hint: Text("Enter Title"),
                  label: Text("Title", style: TextStyle(color: Colors.green)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please Enter Title";
                  } else if ((value.trim()).length < 4) {
                    return "Title Must be at least 4 characters";
                  }
                  return null;
                },
              ),

              SizedBox(height: 15),

              TextFormField(
                controller: _descController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  hint: Text("Enter Description"),
                  label: Text(
                    "Description",
                    style: TextStyle(color: Colors.green),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter Description";
                  } else if ((value.trim()).length < 6) {
                    return "Description must be at least 6 characters";
                  }
                  return null;
                },
              ),

              SizedBox(height: 15),

              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.green),
                  foregroundColor: WidgetStatePropertyAll(Colors.greenAccent),
                  minimumSize: WidgetStatePropertyAll(Size(150, 50)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  elevation: WidgetStatePropertyAll(10.0),
                  side: WidgetStatePropertyAll(
                    BorderSide(width: 2, color: Colors.greenAccent.shade400),
                  ),
                ),
                onPressed: () => submitForm(),
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void submitForm() async {
    if (!formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Error"),
          content: const Text("Please Enter all Fields"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("C L O S E"),
            ),
          ],
        ),
      );
    } else {
      CreateTodoModel responseModel = await TodosServices.createTodo(
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
      );

      if (responseModel.status == 201) {
        final snackBar = SnackBar(
          content: const Text(
            "Todo Created Successfully",
            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Colors.green.shade900, width: 1.5),
          ),
          backgroundColor: Colors.greenAccent,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(20.0),
          duration: const Duration(seconds: 3),
        );

        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        // Navigate to Home
        Navigator.pushNamedAndRemoveUntil(
          context,
          MyRoutes.homeRoute,
              (route) => false,
        );
      }
      else {
        final errorSnackBar = SnackBar(
          content: Text(
            responseModel.message ?? "Error occurred",
            style: TextStyle(color: Colors.orange.shade900, fontWeight: FontWeight.bold),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Colors.orange.shade700, width: 1.5),
          ),
          backgroundColor: Colors.orange.shade100.withOpacity(0.7),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(20.0),
          duration: const Duration(seconds: 4),
        );

        ScaffoldMessenger.of(context).showSnackBar(errorSnackBar);
      }
    }
  }

}
