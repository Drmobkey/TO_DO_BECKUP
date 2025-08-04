import 'package:flutter/material.dart';

class PrioritySelector extends StatelessWidget {
  final String selectedPriority;
  final Function(String) onPriorityChanged;

  const PrioritySelector({
    super.key,
    required this.selectedPriority,
    required this.onPriorityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final priorities = [
      {'name': 'Low', 'color': Colors.green, 'icon': Icons.low_priority},
      {'name': 'Medium', 'color': Colors.orange, 'icon': Icons.remove},
      {'name': 'High', 'color': Colors.red, 'icon': Icons.priority_high},
    ];

    return Row(
      children: priorities.map((priority) {
        final isSelected = selectedPriority == priority['name'];
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () => onPriorityChanged(priority['name'] as String),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (priority['color'] as Color).withOpacity(0.1)
                      : Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? (priority['color'] as Color)
                        : Colors.grey[300]!,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      priority['icon'] as IconData,
                      color: isSelected
                          ? (priority['color'] as Color)
                          : Colors.grey[600],
                      size: 24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      priority['name'] as String,
                      style: TextStyle(
                        color: isSelected
                            ? (priority['color'] as Color)
                            : Colors.grey[600],
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}