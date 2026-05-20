import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:todos/models/todos/get_todos_model.dart';
import 'package:todos/models/todos/update_todo_request_model.dart';
import 'package:todos/pages/utils/apis.dart';
import 'package:todos/pages/utils/routes.dart';

import '../../models/todos/create_todo_model.dart';
import '../../models/todos/delete_todo_response_model.dart';
import '../../models/todos/get_todo_by_id_model.dart';
import '../../models/todos/update_todo_model.dart';

class TodosServices {
  static var client = http.Client();

  static Future<GetTodosModel> getTodos() async {
    try {
      Uri uri = Uri.parse(MyAPI.todosAPI);

      var response = await http.get(uri);

      if (response.statusCode == 200) {
        print(response.body);
        GetTodosModel responseModel = GetTodosModel.fromJson(
          jsonDecode(response.body),
        );
        return responseModel;
      } else {
        return GetTodosModel(
          status: response.statusCode,
          message: "something Went Wrong",
        );
      }
    } catch (err) {
      print(err);
      return GetTodosModel(status: 500, message: "Something went Wrong");
    }
  }

  static Future<GetTodoByIdModel> getTodoById(String id) async {
    try {
      Uri uri = Uri.parse("${MyAPI.todosAPI}/$id");

      var response = await http.get(uri);

      if (response.statusCode == 200) {
        // print(response.body);
        GetTodoByIdModel responseModel = GetTodoByIdModel.fromJson(
          jsonDecode(response.body),
        );
        return responseModel;
      } else {
        return GetTodoByIdModel(
          status: response.statusCode,
          message: "something Went Wrong",
        );
      }
    } catch (err) {
      print(err);
      return GetTodoByIdModel(status: 500, message: "Something went Wrong");
    }
  }

  static Future<DeleteTodoResponseModel> deleteTodo(String id) async {
    try {
      Uri uri = Uri.parse("${MyAPI.todosAPI}/$id");

      var response = await http.delete(uri);

      if (response.statusCode == 200) {
        // print(response.body);
        DeleteTodoResponseModel responseModel =
        DeleteTodoResponseModel.fromJson(jsonDecode(response.body));
        return responseModel;
      } else {
        return DeleteTodoResponseModel(
          status: response.statusCode,
          message: "something Went Wrong",
        );
      }
    } catch (err) {
      print(err);
      return DeleteTodoResponseModel(
        status: 500,
        message: "Something went Wrong",
      );
    }
  }

  static Future<CreateTodoModel> createTodo({ required String title, required String description,}) async {
    try {
      Uri uri = Uri.parse(MyAPI.todosAPI);

      var response = await http.post(
        uri,
        headers: {"Content-type": "application/json"},
        body: jsonEncode({"title": title, "description": description}),
      );

      if (response.statusCode == 201) {
        print(response.body);
        CreateTodoModel responseModel = CreateTodoModel.fromJson(
          jsonDecode(response.body),
        );
        return responseModel;
      } else {
        return CreateTodoModel(
          status: 400,
          message: "something Went Wrong(else)",
        );
      }
    } catch (err) {
      print(err);
      return CreateTodoModel(
        status: 500,
        message: "Something went Wrong(catch)",
      );
    }
  }

  static Future<UpdateTodoModel> updateTodos(String id, UpdateTodoRequestModel requestModel) async {
    try {
      Uri uri = Uri.parse("${MyAPI.todosAPI}/$id");

      var response = await http.put(
          uri,
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(requestModel.toJson())
      );

      if (response.statusCode == 200) {
        // print(response.body);
        UpdateTodoModel responseModel = UpdateTodoModel.fromJson(
          jsonDecode(response.body),
        );
        return responseModel;
      } else {
        return UpdateTodoModel(
          status: response.statusCode,
          message: "something Went Wrong",
        );
      }
    } catch (err) {
      print(err);
      return UpdateTodoModel(status: 500, message: "Something went Wrong");
    }
  }

  static Future<UpdateTodoModel> updateTodosStatus(String id, bool status) async{
    try{
      Uri url = Uri.parse("${MyAPI.todosAPI}/${id}");

      var response = await client.put(
          url,
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "isCompleted": status
          })
      );

      if(response.statusCode == 200){

        UpdateTodoModel responseModel = UpdateTodoModel.fromJson(
          jsonDecode(response.body)
        );
        return responseModel;
      }
      else{
        return UpdateTodoModel(
            status: 400,
            message: "something Went Wrong(else)",
        );
      }
    }
    catch(err){
      print(err);
      return UpdateTodoModel(
        status: 500,
        message: "Something Went Wrong"
      );
    }
  }
}
