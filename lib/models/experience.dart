import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  @JsonKey(includeToJson: false)
  final String? id;

  final String title;
  final String category;
  final String description;
  final String? thumbnail;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final bool isOngoing;
  final int starCount;
  final bool isStarred;

  const Experience({
    this.id,
    required this.title,
    required this.category,
    required this.description,
    this.thumbnail,
    this.startedAt,
    this.endedAt,
    this.isOngoing = false,
    this.starCount = 0,
    this.isStarred = false,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}