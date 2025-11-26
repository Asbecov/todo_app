import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:todo/features/todo/domain/enitities/todo_entity.dart';
import 'package:todo/features/todo/domain/bloc/todo_bloc.dart';

import 'package:todo/features/todo/presentation/widgets/todo_card.dart';

class TodoSection extends StatefulWidget {
  final String title;
  final TodoStatus status;
  final List<(TodoEntity, bool)> todos;

  const TodoSection({
    super.key,
    required this.title,
    required this.status,
    required this.todos,
  });

  @override
  State<TodoSection> createState() => _TodoSectionState();
}

class _TodoSectionState extends State<TodoSection> {
  bool isExpanded = false;

  IconData get _effectiveIcon =>
      isExpanded ? Icons.expand_less : Icons.expand_more;

  void _onExpanded() => setState(() {
    isExpanded = !isExpanded;
  });

  @override
  Widget build(BuildContext context) {
    return DragTarget<TodoEntity>(
      onAcceptWithDetails: (details) => context.read<TodoBloc>().add(
        ChangeStatusTodoEvent(todo: details.data, status: widget.status),
      ),
      builder: (context, candidate, rejected) {
        return Column(
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    offset: Offset(2, 2),
                    blurRadius: 4,
                    color: Color(0x14000809),
                  ),
                  BoxShadow(blurRadius: 6, color: Color(0x05000809)),
                ],
                borderRadius: .circular(8),
              ),
              height: 48,
              margin: .only(bottom: 12),
              child: Material(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: .circular(8.0)),
                clipBehavior: .antiAlias,
                child: InkWell(
                  onTap: _onExpanded,
                  child: Padding(
                    padding: const .symmetric(horizontal: 12.0),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            widget.title,
                            style: TextStyle(fontWeight: .w500),
                            overflow: .ellipsis,
                          ),
                        ),
                        Row(
                          spacing: 12,
                          children: [
                            Text(
                              widget.todos.length.toString(),
                              style: TextStyle(fontWeight: .w500),
                            ),
                            Icon(_effectiveIcon),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (isExpanded)
              ...widget.todos.map(
                (pair) => Padding(
                  padding: .only(bottom: 12),
                  child: TodoCard(todo: pair.$1, isExpired: pair.$2),
                ),
              ),
          ],
        );
      },
    );
  }
}
