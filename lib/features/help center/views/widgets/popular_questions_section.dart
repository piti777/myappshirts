import 'package:flutter/material.dart';
import 'package:myappshirts/features/help%20center/views/widgets/question_card.dart';
import 'package:myappshirts/utils/app_textstyles.dart';

class PopularQuestionsSection extends StatelessWidget {
  const PopularQuestionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'คำถามที่พบบ่อย',
            style: AppTextstyles.withColor(
              AppTextstyles.h3,
              Theme.of(context).textTheme.bodyLarge!.color!,
            ),
          ),
          const SizedBox(height: 16),
          const QuestionCard(
            title: 'ฉันจะติดตามสถานะคำสั่งซื้อได้อย่างไร?',
            icon: Icons.local_shipping_outlined,
          ),
          const SizedBox(height: 12),
          const QuestionCard(
            title: 'วิธีการส่งคืนสินค้า?',
            icon: Icons.local_shipping_outlined,
          ),
        ],
      ),
    );
  }
}
