import 'package:assement_task/controller/task_controller.dart';
import 'package:assement_task/models/task_model.dart';
import 'package:assement_task/screens/task_form_screen.dart';
import 'package:assement_task/utils/app_text_theme.dart';
import 'package:assement_task/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TaskDetailScreen extends StatelessWidget {
  final int taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    final tasksController = Get.find<TasksController>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Task Details')),
      body: FutureBuilder<Task?>(
        future: tasksController.getTaskById(taskId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Loading task details...');
          }

          if (snapshot.hasError) {
            return ErrorDisplayWidget(
              message: snapshot.error.toString(),
              onRetry: () => Get.back(),
            );
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const ErrorDisplayWidget(message: 'Task not found');
          }

          final task = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              children: [
                Hero(
                  tag: 'task_${task.id}',
                  child: Material(
                    type: MaterialType.transparency,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: task.completed
                              ? [Colors.green.shade50, Colors.green.shade100]
                              : [
                                  theme.colorScheme.primaryContainer
                                      .withOpacity(0.3),
                                  theme.colorScheme.primaryContainer
                                      .withOpacity(0.1),
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: task.completed
                                  ? Colors.green.shade700
                                  : Colors.orange.shade700,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              task.status.toUpperCase(),
                              style: AppTextTheme.h4(context).copyWith(
                                color: Colors.white,
                                // fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            task.title,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              decoration: task.completed
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      _buildActionButton(
                        context,
                        Icons.edit,
                        'Edit Task',
                        () => Get.to(() => TaskFormScreen(task: task)),
                        theme.colorScheme.primary,
                      ),
                      const SizedBox(height: 12),
                      _buildActionButton(
                        context,
                        task.completed ? Icons.restore : Icons.check_circle,
                        task.completed
                            ? 'Mark as Pending'
                            : 'Mark as Completed',
                        () {
                          tasksController.toggleTaskCompletion(task.id);
                          Get.back();
                        },
                        theme.colorScheme.primary,
                      ),
                      const SizedBox(height: 12),
                      _buildActionButton(
                        context,
                        Icons.delete,
                        'Delete Task',
                        () async {
                          final shouldDelete = await Get.dialog<bool>(
                            AlertDialog(
                              title: const Text('Delete Task'),
                              content: const Text(
                                'Are you sure you want to delete this task?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Get.back(result: false),
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () => Get.back(result: true),
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.red,
                                  ),
                                  child: const Text('Delete'),
                                ),
                              ],
                            ),
                          );

                          if (shouldDelete == true) {
                            final success = await tasksController.deleteTask(
                              task.id,
                            );
                            if (success) Get.back();
                          }
                        },
                        Colors.red,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onPressed,
    Color color,
  ) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
