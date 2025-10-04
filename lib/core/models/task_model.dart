class TaskModel {
  final String id;
  final String title;
  final String description;
  final String status; // pending, in_progress, completed
  final String priority; // high, medium, low
  final DateTime dueDate;
  final DateTime? completedDate;
  final String assignedTo;
  final String category;
  final String? sourceDocument;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.dueDate,
    this.completedDate,
    required this.assignedTo,
    required this.category,
    this.sourceDocument,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
      priority: json['priority'],
      dueDate: DateTime.parse(json['dueDate']),
      completedDate: json['completedDate'] != null
          ? DateTime.parse(json['completedDate'])
          : null,
      assignedTo: json['assignedTo'],
      category: json['category'],
      sourceDocument: json['sourceDocument'],
    );
  }
}
