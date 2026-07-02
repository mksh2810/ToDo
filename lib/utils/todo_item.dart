import 'package:flutter/material.dart';

class TodoItem extends StatelessWidget {
  final bool isChecked;
  final String todoText;
  final String? doneTime;
  final Function(bool?) onChanged;
  final VoidCallback onDismissed;
  final VoidCallback? onMenuPressed;

  const TodoItem({
    super.key,
    required this.isChecked,
    required this.todoText,
    this.doneTime,
    required this.onChanged,
    required this.onDismissed,
    this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed(),
      background: Container(
        alignment: Alignment.centerRight,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: const Color(0xFFBA1A1A), // danger/error color
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: isChecked ? _buildCompletedItem() : _buildActiveItem(),
    );
  }

  Widget _buildActiveItem() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDBE3ED), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0x0A141C24),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Drag handle
          const Icon(
            Icons.drag_indicator,
            color: Color(0xFFD4C4B2),
            size: 20,
          ),
          const SizedBox(width: 8),
          // Checkbox
          GestureDetector(
            onTap: () => onChanged(true),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(
                  color: const Color(0xFF715668),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Text
          Expanded(
            child: Text(
              todoText,
              style: const TextStyle(
                color: Color(0xFF141C24),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // More Menu button
          IconButton(
            icon: const Icon(Icons.more_vert, color: Color(0xFF827565)),
            onPressed: onMenuPressed,
            splashRadius: 20,
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedItem() {
    return Opacity(
      opacity: 0.65,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFECF4FF), // surface-container-low
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.transparent),
        ),
        child: Row(
          children: [
            const SizedBox(width: 28), // Align with active item's checkbox
            // Custom Checked Box
            GestureDetector(
              onTap: () => onChanged(false),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFF825500), // primary
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.check,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Text and done timestamp
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    todoText,
                    style: const TextStyle(
                      color: Color(0xFF504537), // on-surface-variant
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  if (doneTime != null && doneTime!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      doneTime!,
                      style: const TextStyle(
                        color: Color(0xFF827565),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
