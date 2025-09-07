import 'package:asher_app_customer/features/cart/domain/entities/meal_entity.dart';

class CartEntity {
  final MealEntity meal;
  int quantity;

  CartEntity({
    required this.meal,
    this.quantity = 1,
  });

  double get totalPrice => meal.price * quantity;
}
