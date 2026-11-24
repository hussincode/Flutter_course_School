import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/Providers/ToDoProvider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  final Color mainColor = const Color.fromARGB(255, 31, 181, 163);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,

      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 15, 16, 0),
          color: mainColor,
          child: Consumer<Todoprovider>(
            builder: (context, provider, child) {
              final tasks = provider.todolistmodel?.list ?? [];

              return Column(
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.playlist_add_check,
                        color: Colors.white,
                        size: 28,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "ToDayDo",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${tasks.length} Tasks",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 35),

                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                      ),

                      child: Column(
                        children: [
                          const SizedBox(height: 20),

                          Expanded(
                            child: provider.isloading
                                ? Center(
                                    child: CircularProgressIndicator(
                                      color: mainColor,
                                    ),
                                  )
                                : tasks.isEmpty
                                ? const Center(
                                    child: Text(
                                      "No tasks yet!",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  )
                                : RefreshIndicator(
                                    color: mainColor,
                                    onRefresh: provider.GetToDoList,
                                    child: ListView.builder(
                                      itemCount: tasks.length,
                                      itemBuilder: (context, index) {
                                        final task = tasks[index];

                                        return Container(
                                          margin: const EdgeInsets.only(
                                            bottom: 12,
                                          ),
                                          padding: const EdgeInsets.all(15),
                                          decoration: BoxDecoration(
                                            color: const Color(0xffF5F8F8),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.circle_outlined,
                                                color: mainColor,
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      task['title']
                                                              ?.toString() ??
                                                          'No title',
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 5),
                                                    Text(
                                                      task['description']
                                                              ?.toString() ??
                                                          'No description',
                                                      style: const TextStyle(
                                                        color: Colors.grey,
                                                        fontSize: 13,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AddTaskDialog(context);
        },
        backgroundColor: mainColor,
        foregroundColor: Colors.white,
        elevation: 5,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}

void AddTaskDialog(BuildContext context) {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Add New Task",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: "Task Title",
                prefixIcon: Icon(Icons.title),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Description",
                prefixIcon: Icon(Icons.description),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 31, 181, 163),
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              if (titleController.text.trim().isEmpty) {
                return;
              }

              try {
                await context.read<Todoprovider>().AddToDoList(
                  titleController.text.trim(),
                  descriptionController.text.trim(),
                );

                if (!dialogContext.mounted) return;

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Task added successfully!")),
                );
              } catch (e) {
                if (!dialogContext.mounted) return;

                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text("Error: $e")));
              }
            },
            child: const Text("Add"),
          ),
        ],
      );
    },
  ).then((_) {
    titleController.dispose();
    descriptionController.dispose();
  });
}
