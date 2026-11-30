
import 'package:json_annotation/json_annotation.dart';

part 'project.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Project {
  final String id;
  final String title;
  final String category;
  final String description;
  final int starCount;
  final bool isStarred;
  final List<String> starredByNames;

  const Project({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = const [],
  });

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectToJson(this);
}
