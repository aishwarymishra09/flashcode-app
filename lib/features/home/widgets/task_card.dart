import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_shadow.dart';
import '../models/task_model.dart';
import '../models/task_status.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
  });

  Color _statusColor() {
    switch (task.status) {
      case TaskStatus.pending:
        return Colors.orange;

      case TaskStatus.inProgress:
        return Colors.blue;

      case TaskStatus.completed:
        return Colors.green;
    }
  }

  String _statusText() {
    switch (task.status) {
      case TaskStatus.pending:
        return "Pending";

      case TaskStatus.inProgress:
        return "In Progress";

      case TaskStatus.completed:
        return "Completed";
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(
          AppSpacing.lg,
        ),

        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: AppShadow.card,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 8),

            Text(
              task.difficulty,
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                const Icon(
                  Icons.schedule,
                  size: 18,
                ),

                const SizedBox(width: 6),

                Text(
                  "${task.startTime} - ${task.endTime}",
                ),
              ],
            ),

            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),

              decoration: BoxDecoration(
                color: _statusColor().withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(100),
              ),

              child: Text(
                _statusText(),
                style: TextStyle(
                  color: _statusColor(),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}