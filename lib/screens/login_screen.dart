import 'package:assement_task/controller/auth_controller.dart';
// ignore: library_prefixes
import 'package:assement_task/services/constants.dart' as AppConstants;
import 'package:assement_task/utils/app_text_theme.dart';
import 'package:assement_task/utils/colors.dart';
import 'package:assement_task/utils/size_extension.dart';
import 'package:assement_task/utils/validator.dart';
import 'package:assement_task/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _obscurePassword = true.obs;

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.task_alt,
                    size: 80,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppConstants.appName,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Welcome back! Please login to your account.',
                    style: AppTextTheme.h2(context),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 48),
                  buildTextField(
                    controller: _emailController,
                    label: "eg JohnDow@email.com",
                    hint: "Email",
                    readOnly: false,
                    filled: false,
                    validator: Validators.validateEmail,
                    context: context,
                  ),
                  SizedBox(height: 20.h),
                  buildTextField(
                    controller: _passwordController,
                    label: "eg password",
                    hint: "Password",
                    readOnly: false,
                    filled: false,
                    obscure: _obscurePassword.value,
                    suffix: GestureDetector(
                      onTap: () {
                        _obscurePassword.value = !_obscurePassword.value;
                      },
                      child: Icon(
                        _obscurePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 24.sp,
                        color: AppColor.grey,
                      ),
                    ),
                    validator: Validators.validatePassword,
                    context: context,
                  ),
                  const SizedBox(height: 24),
                  Obx(
                    () => ElevatedButton(
                      onPressed: authController.isLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                authController.login(
                                  _emailController.text.trim(),
                                  _passwordController.text,
                                );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: authController.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
