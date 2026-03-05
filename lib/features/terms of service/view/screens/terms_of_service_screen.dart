import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/features/privacy%20policy/views/widgets/info_section.dart';
import 'package:myappshirts/utils/app_textstyles.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          'เงื่อนไขการให้บริการ',
          style: AppTextstyles.withColor(
            AppTextstyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(screenSize.width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InfoSection(
                title: 'ยินดีต้อนรับสู่ร้านขายสินค้าแฟชั่น',
                content:
                    'โดยการเข้าถึงและใช้งานแอปพลิเคชันนี้ คุณยอมรับและตกลงที่จะผูกพันตามข้อกำหนดและเงื่อนไขของข้อตกลงนี้.',
              ),
              InfoSection(
                title: 'การลงทะเบียนบัญชี',
                content:
                    'การสร้างบัญชีผู้ใช้เป็นสิ่งจำเป็นในการใช้บริการบางอย่างของเรา คุณต้องให้ข้อมูลที่ถูกต้องและครบถ้วนเมื่อทำการลงทะเบียน.',
              ),
              InfoSection(
                title: 'ความรับผิดชอบของผู้ใช้',
                content:
                    'ผู้ใช้ต้องรับผิดชอบในการรักษาความลับของข้อมูลบัญชีผู้ใช้และรหัสผ่านของตนเอง และต้องแจ้งให้เราทราบทันทีหากมีการใช้งานบัญชีโดยไม่ได้รับอนุญาต.',
              ),
              InfoSection(
                title: 'นโยบายความเป็นส่วนตัว',
                content:
                    'การใช้แอปพลิเคชันนี้ยังอยู่ภายใต้นโยบายความเป็นส่วนตัวของเรา ซึ่งอธิบายถึงวิธีการที่เรารวบรวม ใช้ และปกป้องข้อมูลส่วนบุคคลของคุณ.',
              ),
              InfoSection(
                title: 'ทรัพย์สินทางปัญญา',
                content:
                    ' เนื้อหาและวัสดุทั้งหมดที่มีอยู่ในแอปพลิเคชันนี้เป็นทรัพย์สินของเราหรือผู้ให้อนุญาตของเรา และได้รับการคุ้มครองตามกฎหมายทรัพย์สินทางปัญญา.',
              ),
              // InfoSection(
              //   title: 'Termination',
              //   content:
              //       'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.',
              // ),
              const SizedBox(height: 24),
              Text(
                'อัปเดตล่าสุด: 1 มกราคม 2569',
                style: AppTextstyles.withColor(
                  AppTextstyles.bodySmall,
                  isDark ? Colors.grey[400]! : Colors.grey[600]!,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
