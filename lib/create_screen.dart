import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasksapp/data.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final TextEditingController controller = TextEditingController();
  bool isDone = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add New Task")),
      body: Column(
        children: [
          TextField(controller: controller),
          CheckboxListTile(
            title: Text("Is Done"),
            value: isDone,
            onChanged: (value) {
              setState(() {
                isDone = value!;
              });
            },
          ),
          ElevatedButton(
            onPressed: () {
              Provider.of<TaskProvider>(
                context,
                listen: false,
              ).add(Task(title: controller.text, isDone: isDone));
              Navigator.of(context).pop();
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }
}
