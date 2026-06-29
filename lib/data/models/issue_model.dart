import '../../core/constants/enums.dart';
import '../../domain/entities/entities.dart';

class IssueModel {
  IssueModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.reporterId,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String description;
  final IssueCategory category;
  final IssueStatus status;
  final double latitude;
  final double longitude;
  final String address;
  final String reporterId;
  final DateTime createdAt;

  factory IssueModel.fromEntity(IssueEntity entity) {
    return IssueModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      category: entity.category,
      status: entity.status,
      latitude: entity.latitude,
      longitude: entity.longitude,
      address: entity.address,
      reporterId: entity.reporterId,
      createdAt: entity.createdAt,
    );
  }

  IssueEntity toEntity() {
    return IssueEntity(
      id: id,
      title: title,
      description: description,
      category: category,
      status: status,
      latitude: latitude,
      longitude: longitude,
      address: address,
      reporterId: reporterId,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category.name,
        'status': status.name,
        'latitude': latitude,
        'longitude': longitude,
        'address': address,
        'reporterId': reporterId,
        'createdAt': createdAt.toIso8601String(),
      };
}
