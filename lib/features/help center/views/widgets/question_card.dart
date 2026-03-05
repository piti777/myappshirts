import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/utils/app_textstyles.dart';

class QuestionCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const QuestionCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.black.withOpacity(0.2)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(
          title,
          style: AppTextstyles.withColor(
            AppTextstyles.bodyMedium,
            Theme.of(context).textTheme.bodyLarge!.color!,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: isDark ? Colors.grey[400] : Colors.grey[600],
        ),
        onTap: () => _showAnswerBottomSheet(context, title, isDark),
      ),
    );
  }

  void _showAnswerBottomSheet(
    BuildContext context,
    String questions,
    bool isDark,
  ) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    questions,
                    style: AppTextstyles.withColor(
                      AppTextstyles.h3,
                      Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Icons.close,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              _getAnswer(questions),
              style: AppTextstyles.withColor(
                AppTextstyles.bodyMedium,
                isDark ? Colors.grey[400]! : Colors.grey[600]!,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Got It',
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
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  String _getAnswer(String question) {
    final answer = {
      'How to track my order? ':
          'วิธีติดตามคำสั่งซื้อของคุณ:\n\n'
          '1. ไปที่ "สินค้าของฉัน" ในบัญชีของคุณ\n'
          '2. เลือกคำสั่งซื้อที่ต้องการติดตาม\n'
          '3. คลิกที่ "ติดตามคำสั่งซื้อ"\n'
          '4. คุณจะเห็นการอัปเดตตำแหน่งพัสดุแบบเรียลไทม์\n\n'
          'คุณยังสามารถคลิกหมายเลขติดตามในอีเมลยืนยันคำสั่งซื้อเพื่อติดตามพัสดุโดยตรงได้',
      'How to return an item? ':
          'วิธีคืนสินค้า:\n\n'
          '1. ไปที่ "สินค้าของฉัน" ในบัญชีของคุณ\n'
          '2. เลือกคำสั่งซื้อที่มีสินค้าที่ต้องการคืน\n'
          '3. คลิกที่ "คืนสินค้า"\n'
          '4. เลือกเหตุผลในการคืนสินค้า\n'
          '5. พิมพ์ใบปะหน้าสำหรับคืนสินค้า\n'
          '6. บรรจุสินค้าให้มั่นคง\n'
          '7. นำไปส่งที่จุดบริการจัดส่งที่ใกล้ที่สุด\n\n'
          'การคืนสินค้าต้องดำเนินการภายใน 30 วันหลังจากได้รับสินค้า เมื่อเราได้รับสินค้าแล้ว เราจะดำเนินการคืนเงินภายใน 5-7 วันทำการ',
    };
    return answer[question] ??
        'ไม่พบข้อมูล กรุณาติดต่อฝ่ายสนับสนุนเพื่อขอความช่วยเหลือ';
  }
}
