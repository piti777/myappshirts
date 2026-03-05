import 'package:myappshirts/controllers/auth_controller.dart';
import 'package:myappshirts/controllers/cart_controller.dart';
import 'package:myappshirts/controllers/category_controller.dart';
import 'package:myappshirts/controllers/product_controller.dart';
import 'package:myappshirts/controllers/wishilst_controller.dart';
import 'package:myappshirts/utils/firestore_data_seeder.dart';
import 'controllers/theme_controller.dart';
import 'theme/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:myappshirts/controllers/navigation_controller.dart';
import 'package:myappshirts/firebase_options.dart';
import 'view/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
  Get.put(ThemeController());
  Get.put(AuthController());
  Get.put(NavigationController());
  Get.put(ProductController());
  Get.put(CategoryController());
  Get.put(WishilstController());
  Get.put(CartController());

  // the line below is used t seed sample data t firestore (for testing only)
  await FirestoreDataSeeder.seedSampleData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'fashion store',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeController.theme,
      defaultTransition: Transition.fade,
      home: SplashScreen(), // เปลี่ยนกลับเมื่อทดสอบเสร็จ
    );
  }
}
