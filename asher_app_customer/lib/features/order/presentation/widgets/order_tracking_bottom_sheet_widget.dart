
// Order Tracking Bottom Sheet
import 'package:asher_app_customer/features/order/data/models/order_model.dart';
import 'package:flutter/material.dart';

class OrderTrackingBottomSheetWidget extends StatelessWidget {
  final OrderModel order;

  const OrderTrackingBottomSheetWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "تتبع الطلب",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            order.id,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 24),
          
          // Tracking Steps
          _buildTrackingStep(
            title: "تم استلام الطلب",
            subtitle: "تم تأكيد طلبك واستلامه",
            isCompleted: true,
            isFirst: true,
          ),
          _buildTrackingStep(
            title: "قيد التحضير",
            subtitle: "يتم حالياً تحضير طلبك",
            isCompleted: order.status != 'on_the_way' && order.status != 'delivered',
            isActive: order.status == 'preparing',
          ),
          _buildTrackingStep(
            title: "في الطريق",
            subtitle: "طلبك في الطريق إليك",
            isCompleted: order.status != 'delivered',
            isActive: order.status == 'on_the_way',
          ),
          _buildTrackingStep(
            title: "تم التوصيل",
            subtitle: "تم توصيل طلبك بنجاح",
            isCompleted: false,
            isActive: order.status == 'delivered',
            isLast: true,
          ),
          
          const SizedBox(height: 24),
          
          if (order.trackingNumber != null)
            Row(
              children: [
                const Text(
                  "رقم التتبع: ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(order.trackingNumber!),
              ],
            ),
          
          const SizedBox(height: 16),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE2652B),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'حسناً',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingStep({
    required String title,
    required String subtitle,
    required bool isCompleted,
    bool isActive = false,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            if (!isFirst) Container(
              width: 2,
              height: 20,
              color: isCompleted ? const Color(0xFFE2652B) : Colors.grey[300],
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? const Color(0xFFE2652B) : 
                      isCompleted ? const Color(0xFFE2652B) : Colors.grey[300],
              ),
              child: isCompleted 
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
            if (!isLast) Container(
              width: 2,
              height: 20,
              color: isCompleted ? const Color(0xFFE2652B) : Colors.grey[300],
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  color: isActive ? Colors.black : Colors.grey,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}

