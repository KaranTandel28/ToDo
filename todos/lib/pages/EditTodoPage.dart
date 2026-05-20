import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todos/models/todos/update_todo_model.dart';
import 'package:todos/models/todos/update_todo_request_model.dart';
import 'package:todos/pages/utils/routes.dart';
import 'package:todos/services/api/todos_services.dart';

class EditTodoPage extends StatefulWidget {

  const EditTodoPage({super.key});

  @override
  State<EditTodoPage> createState() => _EditTodoPageState();
}

class _EditTodoPageState extends State<EditTodoPage> {

  TextEditingController _titleController = TextEditingController();
  TextEditingController _descController = TextEditingController();

  String title = "";
  String description = "";
  String id = "";

  final GlobalKey<FormState> formKey = GlobalKey();

  UpdateTodoModel model = UpdateTodoModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
      (ModalRoute.of(context)?.settings.arguments ?? <String, dynamic>{})
      as Map;

      _titleController.text = args["title"];
      _descController.text = args["description"];

      setState(() {
        id = args["id"];

      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Todo"),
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
                validator: (value) {
                  if(value!.length < 3){
                    return "Title must be greater than 3";
                  }
                  return null;
                },
                onChanged: (value) {
                  title = value;
                },
                keyboardType: TextInputType.text,
                controller: _titleController,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  hint: Text("Enter Title"),
                  label: Text(
                    "Title",
                    style: TextStyle(color: Colors.deepOrange),
                  ),
                ),
              ),

              SizedBox(height: 15),

              TextFormField(
                validator: (value) {
                  if(value!.length < 5){
                    return "Description must greater than 5 character";
                  }
                  return null;
                },
                onChanged: (value) {
                  description = value;
                },
                keyboardType: TextInputType.text,
                controller: _descController,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  hint: Text("Enter Description"),
                  label: Text(
                    "Description",
                    style: TextStyle(color: Colors.deepOrange),
                  ),
                ),
              ),

              SizedBox(height: 15),

              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.deepOrange),
                  foregroundColor: WidgetStatePropertyAll(Colors.orangeAccent),
                  minimumSize: WidgetStatePropertyAll(Size(150, 50)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  elevation: WidgetStatePropertyAll(10.0),
                  side: WidgetStatePropertyAll(
                    BorderSide(width: 2, color: Colors.orangeAccent.shade400),
                  ),
                ),
                onPressed: () {
                  Submit();
                },
                child: Text("Edit"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void Submit() async {
    if(formKey.currentState!.validate()){
      UpdateTodoRequestModel requestModel = UpdateTodoRequestModel(
        title: _titleController.text,
        description: _descController.text
      );

      UpdateTodoModel responseModel = UpdateTodoModel();

      responseModel = await TodosServices.updateTodos(id, requestModel);

      if(responseModel.status == 200){
        Navigator.pushNamedAndRemoveUntil(context, MyRoutes.homeRoute,(route) => false,);

        SnackBar snackBar = SnackBar(content: Text("Success"));

        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    }
  }
}
