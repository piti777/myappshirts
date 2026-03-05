import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/controllers/auth_controller.dart';
import 'package:myappshirts/utils/app_textstyles.dart';
import 'package:myappshirts/view/widgets/custom_textfield.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //back button
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),

              const SizedBox(height: 20),
              // reset password text
              Text(
                'ลืมรหัสผ่าน',
                style: AppTextstyles.h1.copyWith(
                  color: Theme.of(context).textTheme.bodyLarge!.color!,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ' กรุณาใส่อีเมลที่คุณใช้ลงทะเบียนกับเรา เราจะส่งลิงก์รีเซ็ตรหัสผ่านไปให้คุณ',
                style: AppTextstyles.bodyLarge.copyWith(
                  color: isDark ? Colors.grey[400]! : Colors.grey[600]!,
                ),
              ),

              const SizedBox(height: 40),
              // email textfield
              CustomTextfield(
                label: 'อีเมล',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                controller: _emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'โปรดป้อนอีเมลของคุณ';
                  }
                  if (!GetUtils.isEmail(value)) {
                    return 'โปรดป้อนอีเมลที่ถูกต้อง';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),
              // send reset link button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleSenResetLink,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'ส่งลิงก์รีเซ็ตรหัสผ่าน',
                    style: AppTextstyles.withColor(
                      AppTextstyles.buttonMedium,
                      Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //handle send reset link
  void _handleSenResetLink() async {
    // Validation email input
    if (_emailController.text.trim().isEmpty) {
      Get.snackbar(
        'ผิดพลาด',
        'โปรดป้อนอีเมลของคุณ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }
    if (!GetUtils.isEmail(_emailController.text.trim())) {
      Get.snackbar(
        'ผิดพลาด',
        'โปรดป้อนอีเมลที่ถูกต้อง',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    final AuthController authController = Get.find<AuthController>();

    // show loading indicator
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      final result = await authController.sendPasswordResetEmail(
        email: _emailController.text.trim(),
      );

      // close loading dialog
      Get.back();

      if (result.success) {
        // show success dialog
        showSuccessDialog(Get.context!);
      } else {
        // show error snackbar
        Get.snackbar(
          'ผิดพลาด',
          result.message ??
              'ไม่สามารถส่งอีเมลรีเซ็ตรหัสผ่านได้ โปรดลองอีกครั้งในภายหลัง',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // close loading dialog
      Get.back();

      // show error snackbar
      Get.snackbar(
        'ผิดพลาด',
        'เกิดข้อผิดพลาดที่ไม่คาดคิด โปรดลองใหม่อีกครั้งในภายหลัง',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // show success dialog
  void showSuccessDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Text('ตรวจสอบอีเมลของคุณ', style: AppTextstyles.h3),
        content: Text(
          'เราได้ส่งคำแนะนำในการกู้คืนรหัสผ่านไปยังอีเมลของคุณแล้ว',
          style: AppTextstyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'OK',
              style: AppTextstyles.withColor(
                AppTextstyles.buttonMedium,
                Theme.of(context).primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
