import 'package:dart_json_mapper/dart_json_mapper.dart';
import 'package:acore/acore.dart';

@jsonSerializable
class TeamMember extends BaseEntity<String> {
  String teamId;
  String deviceId;
  String? displayName;
  bool isOwner;
  bool isActive;
  DateTime joinedAt;

  TeamMember({
    required super.id,
    required super.createdDate,
    super.modifiedDate,
    super.deletedDate,
    required this.teamId,
    required this.deviceId,
    this.displayName,
    this.isOwner = false,
    this.isActive = true,
    required this.joinedAt,
  });

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'teamId': teamId,
        'deviceId': deviceId,
        'displayName': displayName,
        'isOwner': isOwner,
        'isActive': isActive,
        'joinedAt': joinedAt.toIso8601String(),
      };

  factory TeamMember.fromJson(Map<String, dynamic> json) {
    return TeamMember(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['createdDate'] as String),
      modifiedDate: json['modifiedDate'] != null ? DateTime.parse(json['modifiedDate'] as String) : null,
      deletedDate: json['deletedDate'] != null ? DateTime.parse(json['deletedDate'] as String) : null,
      teamId: json['teamId'] as String,
      deviceId: json['deviceId'] as String,
      displayName: json['displayName'] as String?,
      isOwner: json['isOwner'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
      joinedAt: DateTime.parse(json['joinedAt'] as String),
    );
  }
}
