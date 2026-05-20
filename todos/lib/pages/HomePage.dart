import 'package:flutter/material.dart';
import 'package:todos/models/todos/get_todos_model.dart';
import 'package:todos/models/todos/update_todo_model.dart';
import 'package:todos/pages/utils/routes.dart';
import 'package:todos/services/api/todos_services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GetTodosModel model = GetTodosModel();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    getData();
  }

  void getData() async {
    model = await TodosServices.getTodos();
    setState(() {
      isLoading = false;
    });
  }

  void changeTodoStatus(String id, bool status) async{
    UpdateTodoModel editTodoResponseModel = UpdateTodoModel();

    editTodoResponseModel  = await TodosServices.updateTodosStatus(id, status);

    if(editTodoResponseModel.status == 200){
      setState(() {
        isLoading = true;
      });
      getData();
    }
    else{
      SnackBar snackBar = SnackBar(content: Text("Something Went Wrong"));

      ScaffoldMessenger.of(context).showSnackBar(snackBar);

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("T O D O S")),
      body: SafeArea(
        child: isLoading
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: EdgeInsets.all(16.0),
                itemCount: model.data != null ? model.data?.length : 0,
                physics: BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  bool isCompleted = model.data![index]!.isCompleted!;

                  OutlinedButton changeStatus;

                  if (isCompleted) {
                    changeStatus = OutlinedButton(
                      style: ButtonStyle(
                        iconColor: WidgetStatePropertyAll(
                          Colors.yellow.shade50,
                        ),
                        foregroundColor: WidgetStatePropertyAll(
                          Colors.yellow.shade200,
                        ),
                      ),
                      onPressed: () {
                        changeTodoStatus(
                            model.data![index]!.id!,
                            false
                        );
                      },
                      child: Icon(Icons.close),
                    );
                  } else {
                    changeStatus = OutlinedButton(
                      style: ButtonStyle(
                        iconColor: WidgetStatePropertyAll(Colors.green),
                        foregroundColor: WidgetStatePropertyAll(
                          Colors.green.shade50,
                        ),
                      ),
                      onPressed: () {
                        changeTodoStatus(
                            model.data![index]!.id!,
                            true
                        );
                      },
                      child: Icon(Icons.check),
                    );
                  }

                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(
                      context,
                      MyRoutes.viewTodoDetails,
                      arguments: {"id": model.data![index]!.id},
                    ),
                    child: Container(
                      padding: EdgeInsets.all(8.0),
                      margin: EdgeInsets.only(bottom: 10.0),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? Colors.green.shade200
                            : Colors.lightBlue.shade200,
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 5.0,
                            spreadRadius: 3.0,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  model.data![index]!.title!,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  model.data![index]!.description!,
                                  softWrap: false,
                                  overflow: TextOverflow.fade,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              OutlinedButton(
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  MyRoutes.editTodoRoute,
                                  arguments: {
                                    "id": model.data![index]!.id,
                                    "title": model.data![index]!.title,
                                    "description": model.data![index]!.description,
                                  },
                                ),
                                child: Icon(Icons.edit),
                              ),
                              SizedBox(width: 5),
                              changeStatus,
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        onPressed: () => Navigator.pushNamed(context, MyRoutes.addTodoRoute),
        child: Icon(Icons.add, color: Colors.green),
      ),
    );
  }
}
