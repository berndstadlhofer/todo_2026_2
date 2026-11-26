import 'package:flutter/material.dart';

class TodosView extends StatefulWidget {
  const new({super.key});

  @override
  State<TodosView> createState() => _TodosViewState();
}

class _TodosViewState extends State<TodosView> {
  late List _todos;

   @override
  void initState() {
    super.initState();
    _todos = [];
  }
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
        title: const Text('Todos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final todo = await Navigator.pushNamed(context, '/neue_todo/');
              setState(() {
                _todos.add(todo);
              });
            },
          ),
        ],
      ),
      body: _todos.isNotEmpty
          ? ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(_todos[index]));
              },
            )
          : const Center(child: Text('Keine Todos vorhanden.')),
    );
  }
}