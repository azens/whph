import 'package:dart_json_mapper/dart_json_mapper.dart';
import 'package:acore/acore.dart';

@jsonSerializable
class Team extends BaseEntity<String> {
  String name;
  String? description;
  String inviteCode;
  String ownerDeviceId;
  bool isActive;

  Team({
    required super.id,
    required super.createdDate,
    super.modifiedDate,
    super.deletedDate,
    required this.name,
    this.description,
    required this.inviteCode,
    required this.ownerDeviceId,
    this.isActive = true,
  });

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'name': name,
        'description': description,
        'inviteCode': inviteCode,
        'ownerDeviceId': ownerDeviceId,
        'isActive': isActive,
      };

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['createdDate'] as String),
      modifiedDate: json['modifiedDate'] != null ? DateTime.parse(json['modifiedDate'] as String) : null,
      deletedDate: json['deletedDate'] != null ? DateTime.parse(json['deletedDate'] as String) : null,
      name: json['name'] as String,
      description: json['description'] as String?,
      inviteCode: json['inviteCode'] as String,
      ownerDeviceId: json['ownerDeviceId'] as String,
      isActive: json['isActive'] as bool? ?? true,
    );
  }
}
