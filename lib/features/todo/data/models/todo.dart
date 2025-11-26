// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

import 'package:todo/features/todo/domain/enitities/todo_entity.dart';

part 'todo.g.dart';

@JsonSerializable()
class Todo implements TodoEntity {
  @override
  final DateTime endDate;
  @override
  final int id;
  @override
  final TodoStatus status;
  @override
  final String title;

  const Todo({
    // ignore: invalid_annotation_target
    @JsonKey(includeToJson: false) required this.id,
    required this.title,
    required this.endDate,
    required this.status,
  });

  factory Todo.fromJson(Map<String, dynamic> json) => _$TodoFromJson(json);

  Map<String, dynamic> toJson() => _$TodoToJson(this);

  @override
  List<Object?> get props => [id, title, endDate, status];

  @override
  bool? get stringify => true;
}
