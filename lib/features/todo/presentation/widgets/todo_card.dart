import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/features/todo/domain/bloc/todo_bloc.dart';
import 'package:todo/features/todo/domain/enitities/todo_entity.dart';

class TodoCard extends StatelessWidget {
  final TodoEntity todo;
  final bool isExpired;

  const TodoCard({super.key, required this.todo, required this.isExpired});

  @override
  Widget build(BuildContext context) {
    return Draggable<TodoEntity>(
      data: todo,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: 180,
          child: _buildCard(context, isDragging: true),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.4, child: _buildCard(context)),
      child: InkWell(
        onLongPress: () {
          showMenu(
            context: context,
            position: .fromDirectional(
              textDirection: .ltr,
              start: 0,
              top: 48,
              end: double.infinity,
              bottom: 0,
            ),
            items: [
              PopupMenuItem(
                child: Row(
                  spacing: 12,
                  children: [Icon(Icons.delete), const Text("Удалить")],
                ),
                onTap: () =>
                    context.read<TodoBloc>().add(RemoveTodoEvent(todo: todo)),
              ),
            ],
          );
        },
        child: _buildCard(context),
      ),
    );
  }

  Widget _buildCard(BuildContext context, {bool isDragging = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.all(16),
      height: 92,
      decoration: BoxDecoration(
        color: isDragging ? Colors.grey.shade300 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            offset: Offset(2, 2),
            blurRadius: 4,
            color: Color(0x14000809),
          ),
          BoxShadow(blurRadius: 6, color: Color(0x05000809)),
        ],
      ),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisAlignment: .spaceBetween,
        mainAxisSize: .max,
        children: [
          Row(
            spacing: 5,
            crossAxisAlignment: .center,
            children: [
              Icon(Icons.bookmark, color: Color(0xFFFF5A5A), size: 16),
              Expanded(
                child: Text(
                  todo.title,
                  overflow: .ellipsis,
                  style: const TextStyle(fontSize: 16, fontWeight: .w500),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Expanded(
                child: Row(
                  spacing: 5,
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      size: 16,
                      color: Color(0xFF50555C),
                    ),
                    Expanded(
                      child: Text(
                        formatDate(todo.endDate),
                        overflow: .ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF50555C),
                          fontWeight: .w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (isExpired && !isDragging)
                Container(
                  padding: const .symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Color(0xFFFF5A5A),
                    borderRadius: .circular(4),
                  ),
                  child: const Text(
                    "Просрочено",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: .w500,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

String formatDate(DateTime date) {
  final now = DateTime.now();

  const months = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ];

  final day = date.day;
  final month = months[date.month - 1];

  if (date.year == now.year) {
    return '$day $month';
  } else {
    final yearShort = date.year % 100;
    return '$day $month ${yearShort.toString().padLeft(2, '0')} ';
  }
}
