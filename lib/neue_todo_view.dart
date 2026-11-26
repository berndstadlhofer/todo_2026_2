import 'package:flutter/material.dart';

class NeueTodoView extends StatefulWidget {
  const new({super.key});

  @override
  State<NeueTodoView> createState() => _NeueTodoViewState();
}

class _NeueTodoViewState extends State<NeueTodoView> {
  late final TextEditingController _todo;

  @override
  void initState() {
    super.initState();
    _todo = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
        title: const Text('Neue Todo'),
      ),
      body: Container(
        color: Colors.grey[100],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _todo,
                decoration: const InputDecoration(
                  labelText: 'Todo eingeben',
                ),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  // Hier können Sie die Logik zum Speichern der Notiz implementieren
                  String todoText = _todo.text;
                  if(todoText.isNotEmpty) {
                     Navigator.pop(context, todoText); // Zurück zur vorherigen Ansicht
                  } 
                },
                child: const Text('Speichern'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
