import 'package:asher_app_customer/features/cart/domain/entities/cart_entity.dart';
import 'package:asher_app_customer/features/cart/domain/entities/meal_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'cart_state.dart';

// Cubit for Cart State Management
class CartCubit extends Cubit<List<CartEntity>> {
  CartCubit() : super([]);

  void addToCart(MealEntity meal) {
    final currentState = List<CartEntity>.from(state);
    final existingIndex = currentState.indexWhere((item) => item.meal.id == meal.id);
    
    if (existingIndex >= 0) {
      currentState[existingIndex].quantity++;
    } else {
      currentState.add(CartEntity(meal: meal));
    }
    
    emit(currentState);
  }

  void removeFromCart(String mealId) {
    final currentState = List<CartEntity>.from(state);
    currentState.removeWhere((item) => item.meal.id == mealId);
    emit(currentState);
  }

  void updateQuantity(String mealId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(mealId);
      return;
    }
    
    final currentState = List<CartEntity>.from(state);
    final existingIndex = currentState.indexWhere((item) => item.meal.id == mealId);
    
    if (existingIndex >= 0) {
      currentState[existingIndex].quantity = newQuantity;
      emit(currentState);
    }
  }

  void clearCart() {
    emit([]);
  }

  double get totalAmount {
    return state.fold(0, (total, item) => total + item.totalPrice);
  }

  int get totalItems {
    return state.fold(0, (total, item) => total + item.quantity);
  }
}
