import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/features/privacy%20policy/views/widgets/info_section.dart';
import 'package:myappshirts/utils/app_textstyles.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          'นโยบายความเป็นส่วนตัว',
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
                title: 'ข้อมูลที่เราเก็บรวบรวม',
                content:
                    ' เราเก็บรวบรวมข้อมูลที่คุณให้ไว้กับเราโดยตรง ซึ่งรวมถึงชื่อ ที่อยู่อีเมล และข้อมูลการจัดส่ง',
              ),
              InfoSection(
                title: 'เราใช้ข้อมูลอย่างไร',
                content:
                    'เราใช้ข้อมูลที่เราเก็บรวบรวมเพื่อให้บริการ บำรุงรักษา และปรับปรุงบริการ ประมวลผลธุรกรรมของคุณ และส่งข้อมูลอัปเดตให้คุณ',
              ),
              InfoSection(
                title: 'การแบ่งปันข้อมูล',
                content:
                    'เราไม่ขายหรือให้เช่าข้อมูลส่วนบุคคลของคุณแก่บุคคลที่สามโดยไม่ได้รับความยินยอมจากคุณ ยกเว้นในกรณีที่จำเป็นเพื่อให้บริการหรือปฏิบัติตามข้อกำหนดทางกฎหมาย',
              ),
              InfoSection(
                title: 'ความปลอดภัยของข้อมูล',
                content:
                    'ความปลอดภัยของข้อมูลของคุณมีความสำคัญต่อเรา เราใช้มาตรการรักษาความปลอดภัยทางเทคนิคและองค์กรที่เหมาะสมเพื่อปกป้องข้อมูลของคุณจากการเข้าถึง การเปิดเผย การเปลี่ยนแปลง หรือการทำลายที่ไม่ได้รับอนุญาต ',
              ),
              InfoSection(
                title: 'สิทธิ์ของคุณ',
                content:
                    'คุณมีสิทธิ์เข้าถึง แก้ไข หรือลบข้อมูลส่วนบุคคลของคุณ คุณยังสามารถเลือกไม่รับการสื่อสารทางการตลาดจากเราได้ตลอดเวลา ',
              ),
              InfoSection(
                title: 'การเปลี่ยนแปลงนโยบายความเป็นส่วนตัว ',
                content:
                    'เราขอสงวนสิทธิ์ในการปรับปรุงนโยบายความเป็นส่วนตัวนี้เป็นครั้งคราว เราจะแจ้งให้คุณทราบเกี่ยวกับการเปลี่ยนแปลงที่สำคัญผ่านทางอีเมลหรือการแจ้งเตือนบนแอปพลิเคชัน',
              ),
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
