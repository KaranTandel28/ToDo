import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todos/models/todos/delete_todo_response_model.dart';
import 'package:todos/models/todos/get_todo_by_id_model.dart';
import 'package:todos/pages/utils/routes.dart';
import 'package:todos/services/api/todos_services.dart';

class ViewTodoDetailPage extends StatefulWidget {
  const ViewTodoDetailPage({super.key});

  @override
  State<ViewTodoDetailPage> createState() => _ViewTodoDetailPageState();
}

class _ViewTodoDetailPageState extends State<ViewTodoDetailPage> {
  GetTodoByIdModel model = GetTodoByIdModel();
  bool _isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
          (ModalRoute.of(context)?.settings.arguments ?? <String, dynamic>{})
              as Map;

      // print();

      String id = args["id"];

      getData(id);
    });
  }

  void getData(String id) async {
    model = await TodosServices.getTodoById(id);
    // print(jsonEncode(model));

    setState(() {
      _isLoading = false;
    });
  }

  String convertDateTime(String date) {
    DateTime dataTime = DateTime.parse(date);
    date = "${dataTime.day}-${dataTime.month}-${dataTime.year}";
    return date;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("View Todo Detail"),
          automaticallyImplyLeading: false,
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(CupertinoIcons.back),
          ),
        ),
        body: SafeArea(
          child: _isLoading
              ? Center(child: CircularProgressIndicator())
              : Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(10.0),
                  margin: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    color: Colors.greenAccent,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Title: ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            WidgetSpan(child: SizedBox(width: 2)),
                            TextSpan(
                              text: model.data!.title!,
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(model.data!.description ?? "NO Description"),
                      SizedBox(height: 5),
                      Text(convertDateTime(model.data!.createdAt!)),
                      Center(
                        child: ElevatedButton.icon(
                          icon: Icon(CupertinoIcons.delete),
                          onPressed: () async {
                            DeleteTodoResponseModel responseModel =
                                DeleteTodoResponseModel();
                            responseModel = await TodosServices.deleteTodo(
                              model.data!.id!,
                            );

                            if (responseModel.status == 200) {
                              final snackBar = SnackBar(
                                content: Text(
                                  "Todo Deleted Successfully",
                                  style: TextStyle(
                                    color: Colors.deepOrange.shade900,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: BorderSide(
                                    color: Colors.red.shade900,
                                    width: 1.5,
                                  ),
                                ),
                                backgroundColor: Colors.red.withOpacity(0.80),
                                behavior: SnackBarBehavior.floating,
                                margin: const EdgeInsets.all(20.0),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 15,
                                ),
                                duration: Duration(seconds: 3),
                              );
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(snackBar);
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                MyRoutes.homeRoute,
                                (route) => false,
                              );
                            } else {
                              SnackBar(content: Text(responseModel.message!));
                            }
                          },
                          label: Text("D E L E T E", style: TextStyle(fontWeight: FontWeight.bold),),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
