import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasksapp/create_screen.dart';
import 'package:tasksapp/data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasksList = context.watch<TaskProvider>().tasksList;

    return Scaffold(
      appBar: AppBar(title: Text("My Daily Tasks")),
      body: ListView.builder(
        itemCount: tasksList.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(8),
            ),

            child: ListTile(
              title: Text(tasksList[index].title),
              leading: Checkbox(
                value: tasksList[index].isDone,
                onChanged: (value) {
                  Provider.of<TaskProvider>(
                    context,
                    listen: false,
                  ).complete(index, value!);
                },
              ),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<TaskProvider>(
                    context,
                    listen: false,
                  ).delete(index);
                },
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => CreateScreen())),
      ),
    );
  }
}
