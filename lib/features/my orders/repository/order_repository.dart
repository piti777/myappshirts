import 'package:myappshirts/features/my%20orders/model/order.dart';

class OrderRepository {
  List<Order> getOrders() {
    return [
      Order(
        OrderNumber: "123456",
        itemCount: "3 items",
        totalAmount: 59.99,
        status: OrderStatus.active,
        imageUrl: "assets/images/shoe.jpg",
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Order(
        OrderNumber: "123456",
        itemCount: "2 items",
        totalAmount: 59.99,
        status: OrderStatus.active,
        imageUrl: "assets/images/laptop.jpg",
        orderDate: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      Order(
        OrderNumber: "123456",
        itemCount: "1 items",
        totalAmount: 59.99,
        status: OrderStatus.active,
        imageUrl: "assets/images/shoe2.jpg",
        orderDate: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      Order(
        OrderNumber: "123456",
        itemCount: "5 items",
        totalAmount: 59.99,
        status: OrderStatus.active,
        imageUrl: "assets/images/shoes2.jpg",
        orderDate: DateTime.now().subtract(const Duration(hours: 7)),
      ),
    ];
  }

  List<Order> getOrdersByStatus(OrderStatus status) {
    return getOrders().where((order) => order.status == status).toList();
  }
}
