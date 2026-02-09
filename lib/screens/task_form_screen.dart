import 'package:assement_task/controller/task_controller.dart';
import 'package:assement_task/models/task_model.dart';
import 'package:assement_task/utils/validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TaskFormScreen extends StatelessWidget {
  final Task? task;

  TaskFormScreen({Key? key, this.task}) : super(key: key);

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _isCompleted = false.obs;
  final _isSubmitting = false.obs;

  bool get _isEditing => task != null;

  @override
  Widget build(BuildContext context) {
    final tasksController = Get.find<TasksController>();
    final theme = Theme.of(context);

    if (_isEditing) {
      _titleController.text = task!.title;
      _isCompleted.value = task!.completed;
    }

    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Task' : 'Create Task')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isEditing ? Icons.edit : Icons.add_task,
                  size: 48,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Obx(
              () => TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Task Title *',
                  hintText: 'Enter task description',
                  prefixIcon: const Icon(Icons.title),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                ),
                validator: Validators.validateTitle,
                maxLines: 3,
                minLines: 1,
                textCapitalization: TextCapitalization.sentences,
                enabled: !_isSubmitting.value,
              ),
            ),
            const SizedBox(height: 24),
            Obx(
              () => Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: theme.colorScheme.outline.withOpacity(0.2),
                  ),
                ),
                child: SwitchListTile(
                  value: _isCompleted.value,
                  onChanged: _isSubmitting.value
                      ? null
                      : (value) => _isCompleted.value = value,
                  title: Text(_isCompleted.value ? 'Completed' : 'Pending'),
                  subtitle: Text(
                    _isCompleted.value
                        ? 'This task is marked as completed'
                        : 'This task is pending',
                  ),
                  secondary: Icon(
                    _isCompleted.value ? Icons.check_circle : Icons.pending,
                    color: _isCompleted.value ? Colors.green : Colors.orange,
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Obx(
              () => ElevatedButton(
                onPressed: _isSubmitting.value
                    ? null
                    : () {
                        _handleSubmit(tasksController);
                        Future.delayed(const Duration(seconds: 1), () {
                          Get.back();
                        });
                      },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isSubmitting.value
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        _isEditing ? 'Update Task' : 'Create Task',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 12),
            Obx(
              () => OutlinedButton(
                onPressed: _isSubmitting.value ? null : () => Get.back(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSubmit(TasksController controller) async {
    if (_formKey.currentState!.validate()) {
      _isSubmitting.value = true;

      final newTask = Task(
        id: task?.id ?? DateTime.now().millisecondsSinceEpoch,
        title: _titleController.text.trim(),
        completed: _isCompleted.value,
        userId: task?.userId ?? 1,
        createdAt: task?.createdAt ?? DateTime.now(),
      );

      bool success;
      if (_isEditing) {
        success = await controller.updateTask(task!.id, newTask);
      } else {
        success = await controller.createTask(newTask);
      }

      _isSubmitting.value = false;
      if (success) {
        Get.back();
      }
    }
  }
}
