import 'package:flutter/material.dart';
import 'package:to_do/models/to_do_task.dart';

enum Category { cook, travel, work, leisure }

const categoryIcons = {
  Category.cook: Icons.lunch_dining,
  Category.travel: Icons.flight_takeoff,
  Category.leisure: Icons.movie,
  Category.work: Icons.work,
};

class ToDo {
  ToDo({required this.title, required this.category}) : task = [];

  String title;
  Category category;
  final List<ToDoTask> task;
}
