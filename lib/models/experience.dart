import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio experience entry synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    this.id,
    required this.title,
    this.organization = '',
    this.description = '',
    this.category = 'full-time',
    this.categoryDisplay = '',
    this.thumbnail,
    required this.startedAt,
    this.endedAt,
    this.isOngoing = false,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;

  @JsonKey(defaultValue: '')
  final String organization;

  @JsonKey(defaultValue: '')
  final String description;

  @JsonKey(defaultValue: 'full-time')
  final String category;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryDisplay;

  @JsonKey(includeIfNull: false)
  final String? thumbnail;

  final String startedAt;

  @JsonKey(includeIfNull: false)
  final String? endedAt;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isOngoing;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
