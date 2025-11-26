// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Todo _$TodoFromJson(Map<String, dynamic> json) => Todo(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  endDate: DateTime.parse(json['endDate'] as String),
  status: $enumDecode(_$TodoStatusEnumMap, json['status']),
);

Map<String, dynamic> _$TodoToJson(Todo instance) => <String, dynamic>{
  'endDate': instance.endDate.toIso8601String(),
  'status': _$TodoStatusEnumMap[instance.status]!,
  'title': instance.title,
};

const _$TodoStatusEnumMap = {
  TodoStatus.todo: 'todo',
  TodoStatus.inProgress: 'inProgress',
  TodoStatus.evaluating: 'evaluating',
  TodoStatus.done: 'done',
};
