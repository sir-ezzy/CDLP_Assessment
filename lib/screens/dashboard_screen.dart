import 'package:assement_task/controller/auth_controller.dart';
import 'package:assement_task/controller/task_controller.dart';
import 'package:assement_task/controller/theme_controller.dart';
import 'package:assement_task/screens/task_detail_screen.dart';
import 'package:assement_task/utils/app_routes.dart';
import 'package:assement_task/utils/app_text_theme.dart';
import 'package:assement_task/utils/colors.dart';
import 'package:assement_task/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/task_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final tasksController = Get.put(TasksController());
    final themeController = Get.find<ThemeController>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                themeController.themeMode == ThemeMode.dark
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: () => themeController.toggleTheme(),
              tooltip: 'Toggle theme',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final shouldLogout = await Get.dialog<bool>(
                AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Get.back(result: false);
                      },
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back(result: true);
                        Get.offAllNamed(AppRoutes.loginPage);
                      },
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );

              if (shouldLogout == true) {
                authController.logout();
              }
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          Obx(
            () => Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withAlpha(77),
                border: Border(
                  bottom: BorderSide(
                    color: theme.colorScheme.outline.withAlpha(51),
                  ),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: theme.colorScheme.primary,
                    child: Text(
                      authController.user?.name.substring(0, 1).toUpperCase() ??
                          'U',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          authController.user?.name ?? 'User',
                          style: AppTextTheme.h2(
                            context,
                          ).copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          authController.user?.email ?? '',
                          style: AppTextTheme.h4(context),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${tasksController.tasks.length} tasks',
                      style: AppTextTheme.h4(context).copyWith(
                        color: AppColor.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: Obx(() => _buildTaskList(tasksController, theme))),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(AppRoutes.taskformPage),
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
    );
  }

  Widget _buildTaskList(TasksController controller, ThemeData theme) {
    if (controller.isLoading && controller.tasks.isEmpty) {
      return const LoadingWidget(message: 'Loading tasks...');
    }

    if (controller.error.isNotEmpty && controller.tasks.isEmpty) {
      return ErrorDisplayWidget(
        message: controller.error,
        onRetry: () => controller.fetchTasks(),
      );
    }

    if (controller.tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_outlined,
              size: 80,
              color: theme.colorScheme.primary.withAlpha(128),
            ),
            const SizedBox(height: 16),
            Text(
              'No tasks yet',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.onSurface.withAlpha(128),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the + button to create your first task',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withAlpha(128),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => controller.refreshTasks(),
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 80),
        itemCount: controller.tasks.length,
        itemBuilder: (context, index) {
          final task = controller.tasks[index];

          return Hero(
            tag: 'task_${task.id}',
            child: Material(
              type: MaterialType.transparency,
              child: TaskCard(
                task: task,
                onTap: () => Get.to(() => TaskDetailScreen(taskId: task.id)),
                onToggle: (value) => controller.toggleTaskCompletion(task.id),
              ),
            ),
          );
        },
      ),
    );
  }
}
