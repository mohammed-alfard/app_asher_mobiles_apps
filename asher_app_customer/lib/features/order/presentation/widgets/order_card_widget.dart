import 'package:asher_app_customer/features/order/data/models/order_model.dart';
import 'package:asher_app_customer/features/order/presentation/blocs/cubit/orders_cubit.dart';

import 'package:asher_app_customer/features/order/presentation/widgets/order_tracking_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class OrderCardWidget extends StatelessWidget {
  final OrderModel order;

  const OrderCardWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.id,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(order.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getStatusText(order.status),
                    style: TextStyle(
                      color: _getStatusColor(order.status),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Order Items Preview
            Text(
              '${order.items.length} عنصر • ${order.totalAmount.toStringAsFixed(2)} ر.س',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            
            // Items Images
            SizedBox(
              height: 50,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: order.items.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) => Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[200],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      order.items[index].imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.fastfood, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            
            // Delivery Info
            Row(
              children: [
                const Icon(Iconsax.location, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    order.deliveryAddress,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            
            // if (order.estimatedDelivery != null)
            //   Row(
            //     children: [
            //       const Icon(Iconsax.clock, size: 16, color: Colors.grey),
            //       const SizedBox(width: 8),
            //       Text(
            //         'التوصيل المتوقع: ${_formatDate(order.estimatedDelivery!)}',
            //         style: const TextStyle(
            //           fontSize: 13,
            //           color: Colors.grey,
            //         ),
            //       ),
            //     ],
            //   ),
            
            const SizedBox(height: 16),
            
            // Action Buttons
            Row(
              children: [
                if (order.status == 'preparing' || order.status == 'on_the_way')
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                      //  context.read<OrdersCubit>().cancelOrder(order.id);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('إلغاء الطلب'),
                    ),
                  ),
                
                if (order.status == 'preparing' || order.status == 'on_the_way')
                  const SizedBox(width: 12),
                
                if (order.status == 'preparing' || order.status == 'on_the_way')
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Track order
                        _showOrderTracking(context, order);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE2652B),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'تتبع الطلب',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                
                if (order.status == 'delivered' || order.status == 'cancelled')
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                      //  context.read<OrdersCubit>().reorder(order.id);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE2652B),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'إعادة الطلب',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'preparing':
        return Colors.orange;
      case 'on_the_way':
        return Colors.blue;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'preparing':
        return 'قيد التحضير';
      case 'on_the_way':
        return 'في الطريق';
      case 'delivered':
        return 'تم التوصيل';
      case 'cancelled':
        return 'ملغى';
      default:
        return 'غير معروف';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _showOrderTracking(BuildContext context, OrderModel order) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      isScrollControlled: true,
      builder: (context) => OrderTrackingBottomSheetWidget(order: order),
    );
  }
}
