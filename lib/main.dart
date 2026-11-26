
import 'package:flutter/material.dart';
import 'package:todo/neue_todo_view.dart';
import 'package:todo/todos_view.dart';

void main(){
  runApp(
    MaterialApp(
      home: TodosView(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/neue_todo/': (context) => const NeueTodoView(),
      },
    ),
  );
}