import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/features/my%20orders/model/order.dart';
import 'package:myappshirts/features/my%20orders/repository/order_repository.dart';
import 'package:myappshirts/features/my%20orders/view/widgets/order_card.dart';
import 'package:myappshirts/utils/app_textstyles.dart';

class MyOrdersScreen extends StatelessWidget {
  final OrderRepository _repository = OrderRepository();
  MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.arrow_back_ios,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          title: Text(
            'รายการสั่งซื้อของฉัน',
            style: AppTextstyles.withColor(
              AppTextstyles.h3,
              isDark ? Colors.white : Colors.black,
            ),
          ),
          bottom: TabBar(
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: isDark ? Colors.grey[400] : Colors.grey[600],
            indicatorColor: Theme.of(context).primaryColor,
            tabs: const [
              Tab(text: 'กำลังดำเนินการ'),
              Tab(text: 'สมบูรณ์แล้ว'),
              Tab(text: 'ยกเลิก'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _builddOrderList(context, OrderStatus.active),
            _builddOrderList(context, OrderStatus.completed),
            _builddOrderList(context, OrderStatus.cancelled),
          ],
        ),
      ),
    );
  }

  Widget _builddOrderList(BuildContext context, OrderStatus status) {
    final order = _repository.getOrdersByStatus(status);

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: order.length,
      itemBuilder: (context, index) => OrderCard(
        order: order[index],
        onViewDetails: () {
          // Implement view details functionality
        },
      ),
    );
  }
}
