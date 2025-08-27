import 'package:flutter/material.dart';
import 'package:to_do/models/to_do.dart';

class TodosList extends StatelessWidget {
  const TodosList({
    required this.toDosList,
    required this.openSelectedListTask,
    required this.onRemoveToDo,
    required this.onEditToDo,
    super.key,
  });
  final List<ToDo> toDosList;
  final void Function(ToDo todo) openSelectedListTask;
  final void Function(ToDo todo) onRemoveToDo;
  final void Function(ToDo todo, String newTitle, Category newCategory)
  onEditToDo;

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final newTitleController = TextEditingController();
    Category selectedCategory = Category.cook;

    return ListView.builder(
      itemCount: toDosList.length,
      itemBuilder: (context, index) {
        return Dismissible(
          confirmDismiss: (direction) {
            if (direction == DismissDirection.endToStart) {
              return showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Delete'),
                    content: Text('Are you sure?'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(false);
                        },
                        child: Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          onRemoveToDo(toDosList[index]);
                          Navigator.of(context).pop(true);
                        },
                        child: Text('Delete'),
                      ),
                    ],
                  );
                },
              );
            } else if (direction == DismissDirection.startToEnd) {
              return showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Text Edit'),
                    content: Form(
                      key: formKey,
                      child: SizedBox(
                        height: 130,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: newTitleController,
                              decoration: InputDecoration(
                                label: Text('New Title'),
                                border: OutlineInputBorder(),
                                hintText: 'New Title',
                              ),
                              validator: (value) {
                                if (newTitleController.text.isEmpty) {
                                  return 'Can not be empty';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15.5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                StatefulBuilder(
                                  builder: (context, setState) {
                                    return DropdownButton(
                                      value: selectedCategory,
                                      items: Category.values
                                          .map(
                                            (category) => DropdownMenuItem(
                                              value: category,
                                              child: Text(
                                                category.name.toUpperCase(),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                      onChanged: (value) {
                                        setState(() {
                                          selectedCategory = value!;
                                        });
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            onEditToDo(
                              toDosList[index],
                              newTitleController.text,
                              selectedCategory,
                            );
                            Navigator.pop(context);
                            newTitleController.clear();
                          }
                        },
                        child: Text('Edit'),
                      ),
                    ],
                  );
                },
              );
            }
            return Future.value(false);
          },
          secondaryBackground: Container(
            padding: EdgeInsets.only(right: 20),
            alignment: AlignmentDirectional.centerEnd,
            color: Colors.redAccent.withAlpha(190),
            child: Icon(Icons.delete),
          ),
          background: Container(
            padding: EdgeInsets.only(left: 20),
            alignment: AlignmentDirectional.centerStart,
            color: Colors.amber.withAlpha(190),
            child: Icon(Icons.adjust),
          ),
          onDismissed: (direction) {
            onRemoveToDo(toDosList[index]);
          },
          key: ValueKey(toDosList[index]),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: ListTile(
                leading: Text(toDosList[index].title),
                trailing: Icon(categoryIcons[toDosList[index].category]),
                onTap: () {
                  return openSelectedListTask(toDosList[index]);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
