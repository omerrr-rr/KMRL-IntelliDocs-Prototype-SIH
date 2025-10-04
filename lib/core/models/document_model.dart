class DocumentModel {
  final String id;
  final String title;
  final String type;
  final String description;
  final DateTime dateCreated;
  final DateTime dateModified;
  final String department;
  final String filePath;
  final List<String> tags;
  final String priority;

  DocumentModel({
    required this.id,
    required this.title,
    required this.type,
    required this.description,
    required this.dateCreated,
    required this.dateModified,
    required this.department,
    required this.filePath,
    required this.tags,
    required this.priority,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      id: json['id'],
      title: json['title'],
      type: json['type'],
      description: json['description'],
      dateCreated: DateTime.parse(json['dateCreated']),
      dateModified: DateTime.parse(json['dateModified']),
      department: json['department'],
      filePath: json['filePath'],
      tags: List<String>.from(json['tags']),
      priority: json['priority'],
    );
  }
}
