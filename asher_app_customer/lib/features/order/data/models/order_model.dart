class OrderModel {
  final String id;
  final DateTime orderDate;
  final double totalAmount;
  final String status;
  final List<OrderItem> items;
  final String deliveryAddress;
  final String? trackingNumber;
  final DateTime? estimatedDelivery;

  OrderModel({
    required this.id,
    required this.orderDate,
    required this.totalAmount,
    required this.status,
    required this.items,
    required this.deliveryAddress,
    this.trackingNumber,
    this.estimatedDelivery,
  });
}

// Order Item
class OrderItem {
  final String name;
  final int quantity;
  final double price;
  final String imageUrl;

  OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
    required this.imageUrl,
  });
}
