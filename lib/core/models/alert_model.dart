class AlertModel {
  final String id;
  final String title;
  final String description;
  final String severity; // high, medium, low
  final DateTime timestamp;
  final bool acknowledged;
  final String sourceDocument;
  final String category;

  AlertModel({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.timestamp,
    required this.acknowledged,
    required this.sourceDocument,
    required this.category,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      severity: json['severity'],
      timestamp: DateTime.parse(json['timestamp']),
      acknowledged: json['acknowledged'],
      sourceDocument: json['sourceDocument'],
      category: json['category'],
    );
  }
}
