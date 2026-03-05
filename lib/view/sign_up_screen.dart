import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/controllers/auth_controller.dart';
import 'package:myappshirts/utils/app_textstyles.dart';
import 'package:myappshirts/view/singin_screen.dart';
import 'package:myappshirts/view/widgets/custom_textfield.dart';
import 'package:myappshirts/view/widgets/main_screen.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController =
      TextEditingController();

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
              Text(
                'สร้างบัญชี',
                style: AppTextstyles.h1.copyWith(
                  color: Theme.of(context).textTheme.bodyLarge!.color!,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'ลงทะเบียนเพื่อเริ่มต้นใช้งาน',
                style: AppTextstyles.bodyLarge.copyWith(
                  color: isDark ? Colors.grey[400]! : Colors.grey[600]!,
                ),
              ),
              const SizedBox(height: 40),

              // fulll name textfield
              CustomTextfield(
                label: 'ชื่อ-นามสกุล',
                prefixIcon: Icons.person_outline,
                keyboardType: TextInputType.name,
                controller: _nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              // // phone number textfield
              // CustomTextfield(
              //   label: 'เบอร์โทรศัพท์',
              //   prefixIcon: Icons.phone_outlined,
              //   keyboardType: TextInputType.phone,
              // ),
              const SizedBox(height: 16),
              //email textfield
              CustomTextfield(
                label: 'อีเมล',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                controller: _emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!GetUtils.isEmail(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              //password textfield
              CustomTextfield(
                label: 'รหัสผ่าน',
                prefixIcon: Icons.lock_outline,
                keyboardType: TextInputType.visiblePassword,
                isPassword: true,
                controller: _passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              //confirm password textfield
              CustomTextfield(
                label: 'ยืนยันรหัสผ่าน',
                prefixIcon: Icons.lock_outline,
                keyboardType: TextInputType.visiblePassword,
                isPassword: true,
                controller: _confirmpasswordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your password';
                  }
                  if (value != _passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),
              //sign up button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleSignInUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'ลงทะเบียน',
                    style: AppTextstyles.withColor(
                      AppTextstyles.buttonMedium,
                      Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              //sign in textbutton
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'มีบัญชีอยู่แล้วใช่ไหม? ',
                    style: AppTextstyles.withColor(
                      AppTextstyles.bodyMedium,
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Get.off(() => SinginScreen()),
                    child: Text(
                      'เข้าสู่ระบบ',
                      style: AppTextstyles.withColor(
                        AppTextstyles.buttonMedium,
                        Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // sign up button onpressed
  void _handleSignInUp() async {
    // Validata input fields
    if (_nameController.text.trim().isEmpty) {
      Get.snackbar(
        'ข้อผิดพลาด',
        'กรุณาใส่ชื่อของคุณ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }
    if (_emailController.text.trim().isEmpty) {
      Get.snackbar(
        'ข้อผิดพลาด',
        'กรุณาใส่อีเมลของคุณ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }
    if (_passwordController.text.isEmpty) {
      Get.snackbar(
        'ข้อผิดพลาด',
        'กรุณาใส่รหัสผ่านของคุณ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }
    if (!GetUtils.isEmail(_emailController.text.trim())) {
      Get.snackbar(
        'ข้อผิดพลาด',
        'กรุณาใส่อีเมลที่ถูกต้อง',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    if (_passwordController.text.isEmpty) {
      Get.snackbar(
        'ข้อผิดพลาด',
        'กรุณาใส่รหัสผ่านของคุณ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    if (_passwordController.text.length < 6) {
      Get.snackbar(
        'ข้อผิดพลาด',
        'รหัสผ่านต้องมีความยาวอย่างน้อย 6 ตัวอักษร',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    if (_confirmpasswordController.text != _passwordController) {
      Get.snackbar(
        'ข้อผิดพลาด',
        'รหัสผ่านไม่ตรงกัน',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
    final AuthController authController = Get.find<AuthController>();

    // show loading indicator
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    try {
      final result = await authController.singUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        name: _nameController.text.trim(),
      );

      // close loading dialog
      Get.back();

      if (result.success) {
        Get.snackbar(
          'สำเร็จ',
          result.message ?? 'เข้าสู่ระบบสำเร็จ',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAll(() => const MainScreen());
      } else {
        Get.snackbar(
          'ข้อผิดพลาด',
          result.message ?? 'การเข้าสู่ระบบล้มเหลว',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // close loading dialog
      Get.back();

      Get.snackbar(
        'ข้อผิดพลาด',
        'เกิดข้อผิดพลาดที่ไม่คาดคิด โปรดลองใหม่อีกครั้ง ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
