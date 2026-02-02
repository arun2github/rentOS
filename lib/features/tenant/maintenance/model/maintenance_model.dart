/// Maintenance model - plain Dart class holding maintenance ticket data
class MaintenanceModel {
  final String id;
  final String title;
  final String description;
  final String status;
  final String category;
  final String createdDate;
  final String? resolvedDate;
  final String priority;

  MaintenanceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.category,
    required this.createdDate,
    this.resolvedDate,
    this.priority = 'Medium',
  });

  factory MaintenanceModel.fromJson(Map<String, dynamic> json) {
    return MaintenanceModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      category: json['category'] ?? '',
      createdDate: json['createdDate'] ?? '',
      resolvedDate: json['resolvedDate'],
      priority: json['priority'] ?? 'Medium',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status,
      'category': category,
      'createdDate': createdDate,
      'resolvedDate': resolvedDate,
      'priority': priority,
    };
  }
}
