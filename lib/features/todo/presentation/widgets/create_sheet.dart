import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/features/todo/domain/bloc/todo_bloc.dart';

void showCreateTodoSheet(BuildContext context) {
  showModalBottomSheet(
    useRootNavigator: false,
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _CreateTodoSheet(),
  );
}

class _CreateTodoSheet extends StatefulWidget {
  const _CreateTodoSheet();

  @override
  State<_CreateTodoSheet> createState() => _CreateTodoSheetState();
}

class _CreateTodoSheetState extends State<_CreateTodoSheet> {
  final TextEditingController titleController = TextEditingController();
  DateTime? date;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Создание задачи",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _InputField(label: "Задача", controller: titleController),

            const SizedBox(height: 12),

            _InputField(
              label: "Дата завершения",
              controller: TextEditingController(
                text: date != null
                    ? "${date!.day}.${date!.month}.${date!.year}"
                    : '',
              ),
              readOnly: true,
              suffixIcon: Icons.calendar_today,
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: date ?? now,
                  firstDate: now,
                  lastDate: DateTime(2100),
                );
                if (picked != null) {
                  setState(() => date = picked);
                }
              },
            ),

            const SizedBox(height: 20),

            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Button(
                    onTap: () => Navigator.pop(context),

                    color: Color(0xFFADB3BC),
                    child: Center(
                      child: SizedBox(
                        child: Text(
                          "Отменить",
                          overflow: .ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w400,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Button(
                    onTap: () {
                      if (titleController.text.isEmpty || date == null) return;

                      context.read<TodoBloc>().add(
                        AddTodoEvent(
                          title: titleController.text,
                          endDate: date!,
                        ),
                      );

                      Navigator.pop(context);
                    },

                    disabled: titleController.text.isEmpty,
                    disabledColor: Color(0xAF007D88),
                    color: Color(0xFF007D88),

                    child: Center(
                      child: SizedBox(
                        child: Text(
                          "Применить",
                          overflow: .ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w400,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  final VoidCallback onTap;
  final bool disabled;
  final Color disabledColor;
  final Color color;
  final Widget? child;

  const Button({
    super.key,
    this.disabled = false,
    Color? disabledColor,
    required this.onTap,
    required this.color,
    this.child,
  }) : disabledColor = disabledColor ?? color;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 40,
    child: Material(
      color: !disabled ? color : disabledColor,
      shape: RoundedRectangleBorder(borderRadius: .circular(8)),
      clipBehavior: .antiAlias,
      child: InkWell(onTap: !disabled ? onTap : null, child: child),
    ),
  );
}

class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool readOnly;
  final IconData? suffixIcon;
  final VoidCallback? onTap;

  const _InputField({
    required this.label,
    required this.controller,
    this.readOnly = false,
    this.suffixIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        label: Text(label, style: TextStyle(fontSize: 12, fontWeight: .w400)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xFF007D88), width: 3),
        ),
        suffixIcon: suffixIcon == null ? null : Icon(suffixIcon, size: 20),
      ),
    );
  }
}
