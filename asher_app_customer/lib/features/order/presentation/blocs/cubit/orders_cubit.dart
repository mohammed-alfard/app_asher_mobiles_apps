import 'package:asher_app_customer/core/helpers/connection_checker.dart';
import 'package:asher_app_customer/features/order/data/models/order_model.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersInitial());

  Future<void> loadOrdersCubit() async {
    emit(OrdersLoading());
    try {
      await Future.delayed(Duration(seconds: 1));
      final orders = [
        OrderModel(
          id: '#12345',
          orderDate: DateTime.now().subtract(const Duration(days: 2)),
          totalAmount: 145.00,
          status: 'delivered',
          deliveryAddress: 'الرياض، حي العليا، شارع الملك فهد',
          estimatedDelivery: DateTime.now().add(const Duration(days: 1)),
          trackingNumber: 'TRK789456123',
          items: [
            OrderItem(
              name: 'برجر لحم مشوي',
              quantity: 2,
              price: 60.00,
              imageUrl: 'https://example.com/burger.jpg',
            ),
            OrderItem(
              name: 'بيتزا كبيرة',
              quantity: 1,
              price: 85.00,
              imageUrl: 'https://example.com/pizza.jpg',
            ),
          ],
        ),
        OrderModel(
          id: '#12346',
          orderDate: DateTime.now().subtract(const Duration(hours: 3)),
          totalAmount: 75.50,
          status: 'preparing',
          deliveryAddress: 'الرياض، حي النخيل، شارع العروبة',
          estimatedDelivery: DateTime.now().add(const Duration(hours: 1)),
          items: [
            OrderItem(
              name: 'سلطة سيزر',
              quantity: 1,
              price: 35.50,
              imageUrl: 'https://example.com/salad.jpg',
            ),
            OrderItem(
              name: 'مشروبات غازية',
              quantity: 2,
              price: 20.00,
              imageUrl: 'https://example.com/drink.jpg',
            ),
          ],
        ),
        OrderModel(
          id: '#12347',
          orderDate: DateTime.now().subtract(const Duration(minutes: 30)),
          totalAmount: 120.00,
          status: 'on_the_way',
          deliveryAddress: 'الرياض، حي السليمانية، شارع الثلاثين',
          estimatedDelivery: DateTime.now().add(const Duration(minutes: 45)),
          trackingNumber: 'TRK987654321',
          items: [
            OrderItem(
              name: 'وجبة عائلية',
              quantity: 1,
              price: 120.00,
              imageUrl: 'https://example.com/family_meal.jpg',
            ),
          ],
        ),
      ];

      emit(OrdersLoaded(orders: orders));
    } catch (e) {
      emit(OrderError(message: e.toString()));
    }
  }
}
