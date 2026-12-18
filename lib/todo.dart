class Todo {
  String id;
  String title;
  String note;
  DateTime? dueDate;
  bool isDone;

  Todo({
    required this.id,
    required this.title,
    this.note = '',
    this.dueDate,
    this.isDone = false,
  });
}
