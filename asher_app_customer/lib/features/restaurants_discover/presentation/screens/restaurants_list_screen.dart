import 'dart:io';
import 'package:asher_app_customer/core/helpers/navigator_helper.dart';
import 'package:asher_app_customer/core/helpers/sizer_hleper.dart';
import 'package:asher_app_customer/core/themes/app_colors.dart';

import 'package:asher_app_customer/features/cart/domain/entities/cart_entity.dart';
import 'package:asher_app_customer/features/cart/domain/entities/meal_entity.dart';
import 'package:asher_app_customer/features/cart/presentation/blocs/cubit/cart_cubit.dart';
import 'package:asher_app_customer/features/cart/presentation/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Mock data for demonstration
final List<MealEntity> mockMeals = [
  MealEntity(
    id: "1",
    name: "تشكن فرايز",
    price: 29.0,
    imageUrl:
        "https://images.pexels.com/photos/958545/pexels-photo-958545.jpeg",
    category: "عروض وجبات",
    description: "وجبة دجاج مقلي مع البطاطس",
  ),
  MealEntity(
    id: "2",
    name: "برغر لحم",
    price: 25.0,
    imageUrl:
        "https://images.pexels.com/photos/1639557/pexels-photo-1639557.jpeg",
    category: "عروض وجبات",
    description: "برغر لحم مع الخضار والصلصة",
  ),
  MealEntity(
    id: "3",
    name: "ساندوتش دجاج",
    price: 18.0,
    imageUrl:
        "https://images.pexels.com/photos/2097090/pexels-photo-2097090.jpeg",
    category: "عروض مميزة",
    description: "ساندوتش دجاج مشوي",
  ),
  MealEntity(
    id: "4",
    name: "سلطة سيزر",
    price: 22.0,
    imageUrl:
        "https://images.pexels.com/photos/2097090/pexels-photo-2097090.jpeg",
    category: "وجبات حجم عادي",
    description: "سلطة سيزر مع الدجاج",
  ),
  MealEntity(
    id: "5",
    name: "وجبة أطفال",
    price: 15.0,
    imageUrl:
        "https://images.pexels.com/photos/2097090/pexels-photo-2097090.jpeg",
    category: "وجبات اطفال",
    description: "وجبة أطفال مع هدية",
  ),
];

class RestaurantsListScreen extends StatefulWidget {
  const RestaurantsListScreen({super.key});

  @override
  State<RestaurantsListScreen> createState() => _RestaurantsListScreen();
}

class _RestaurantsListScreen extends State<RestaurantsListScreen> {
  bool checkPhoneNumber = false;
  final Map<String, List<MealEntity>> categoryProducts = {
    "عروض وجبات": mockMeals
        .where((meal) => meal.category == "عروض وجبات")
        .toList(),
    "عروض مميزة": mockMeals
        .where((meal) => meal.category == "عروض مميزة")
        .toList(),
    "وجبات حجم عادي": mockMeals
        .where((meal) => meal.category == "وجبات حجم عادي")
        .toList(),
    "وجبات اطفال": mockMeals
        .where((meal) => meal.category == "وجبات اطفال")
        .toList(),
  };
  String? selectedCategory;

  @override
  void initState() {
    super.initState();
    selectedCategory = categoryProducts.keys.first;
  }

  @override
  Widget build(BuildContext context) {
    final traYCard =
        (MediaQuery.sizeOf(context).height) -
        (MediaQuery.sizeOf(context).height - 130);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 249, 249),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(130),
        child: Stack(
          children: [
            AppBar(
              automaticallyImplyLeading: false,
              flexibleSpace: SizedBox(
                width: MediaQuery.sizeOf(context).width,
                child: Container(
                  width: MediaQuery.sizeOf(context).width,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        "https://images.pexels.com/photos/958545/pexels-photo-958545.jpeg?auto=compress&cs=tinysrgb&w=1200",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              elevation: 0,
              backgroundColor: Colors.transparent,
            ),
            Positioned(
              top:
                  MediaQuery.of(context).size.height * 0.04, // ~4% from top
              right:
                  MediaQuery.of(context).size.width *
                  0.04, // ~4% from right
              child: GestureDetector(
                onTap: () {
              Navigator.of(context).pop();

                },
                child: Container(
                  padding: const EdgeInsets.only(
                    right: 15,
                    left: 9,
                    top: 9,
                    bottom: 9,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const Icon(Icons.arrow_back_ios, size: 20),
                ),
              ),
            ),
            
            // Cart button (Top Left)
            Positioned(
              top:
                  MediaQuery.of(context).size.height *
                  0.04, // same height as back button
              left:
                  MediaQuery.of(context).size.width * 0.04, // ~4% from left
              child: BlocBuilder<CartCubit, List<CartEntity>>(
                builder: (context, cartItems) {
                  if (cartItems.isEmpty) {
                    return const SizedBox();
                  }
                  return Badge(
                    label: Text(cartItems.length.toString()),
                    child: IconButton(
                      onPressed: () {
                        NavigatorHelper.push(CartScreen());
                      },
                      icon: const Icon(
                        Icons.shopping_cart,
                        color: Colors.white,
                        size:
                            40, // use black for consistency with back button
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              transform: Matrix4.translationValues(0, traYCard, 0),
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  width: MediaQuery.sizeOf(context).width - 50,
                  height: Platform.isIOS ? 150 : 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(
                          255,
                          164,
                          163,
                          163,
                        ).withOpacity(0.25),
                        spreadRadius: 0,
                        blurRadius: 15,
                        offset: const Offset(1, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    textDirection: TextDirection.rtl,
                    children: [
                      Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.grey[200],
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                image: const DecorationImage(
                                  image: AssetImage(
                                    '/Users/mohammedasiri/Desktop/delivery_project/delivery_moblie_app/assets/images/Unknown-2.png',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width - 150,
                                child: const Row(
                                  textDirection: TextDirection.rtl,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "هرفي",
                                      style: TextStyle(
                                        fontSize: 21,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      textDirection: TextDirection.rtl,
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Colors.orange,
                                          size: 16,
                                        ),
                                        Text(
                                          "4.8",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color.fromARGB(
                                              255,
                                              87,
                                              87,
                                              87,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Text(
                                "وجبات سريعة",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color.fromARGB(255, 164, 164, 164),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Container(
                        color: const Color.fromARGB(255, 229, 229, 229),
                        height: 0.5,
                      ),
                      const SizedBox(height: 15),
                      Row(
                        textDirection: TextDirection.rtl,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          const Column(
                            textDirection: TextDirection.rtl,
                            children: [
                              Icon(
                                Icons.directions_car,
                                size: 15,
                                color: Color.fromARGB(255, 167, 167, 167),
                              ),
                              Text(
                                "المسافة",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 167, 167, 167),
                                ),
                              ),
                              Text(
                                "2 كم",
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 167, 167, 167),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            color: const Color.fromARGB(255, 229, 229, 229),
                            width: 0.5,
                            height: 50,
                          ),
                          const Column(
                            textDirection: TextDirection.rtl,
                            children: [
                              Icon(
                                Icons.money,
                                size: 15,
                                color: Color.fromARGB(255, 167, 167, 167),
                              ),
                              Text(
                                "الحد الأدنى",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 167, 167, 167),
                                ),
                              ),
                              Text(
                                "25 ريال",
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 167, 167, 167),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            color: const Color.fromARGB(255, 229, 229, 229),
                            width: 0.5,
                            height: 50,
                          ),
                          const Column(
                            textDirection: TextDirection.rtl,
                            children: [
                              Icon(
                                Icons.timer_sharp,
                                size: 15,
                                color: Color.fromARGB(255, 167, 167, 167),
                              ),
                              Text(
                                "يغلق",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 167, 167, 167),
                                ),
                              ),
                              Text(
                                "11:00 م",
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color.fromARGB(255, 167, 167, 167),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Container(
        transform: Matrix4.translationValues(0, traYCard, 0),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoryProducts.keys.length,
                  itemBuilder: (context, index) {
                    String catg = categoryProducts.keys.elementAt(index);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = catg;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: selectedCategory == catg
                              ? AppColors.primary.withOpacity(0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: selectedCategory == catg
                              ? Border.all(color: AppColors.primary, width: 1)
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            catg,
                            style: TextStyle(
                              color: selectedCategory == catg
                                  ? AppColors.primary
                                  : const Color.fromARGB(255, 96, 96, 96),
                              fontWeight: selectedCategory == catg
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Divider(color: Color.fromARGB(255, 229, 229, 229)),
              const SizedBox(height: 16),
              Expanded(
                child: selectedCategory != null
                    ? ListView.builder(
                        itemCount: categoryProducts[selectedCategory!]!.length,
                        itemBuilder: (context, productIndex) {
                          final meal =
                              categoryProducts[selectedCategory!]![productIndex];
                          return _buildMealCard(context, meal);
                        },
                      )
                    : const Center(child: Text("Select a category")),
              ),
              SizedBox(height: SizerHelper.h(context, 14)),
            ],
          ),
        ),
      ),
      floatingActionButton: BlocBuilder<CartCubit, List<CartEntity>>(
        builder: (context, cartItems) {
          if (cartItems.isEmpty) {
            return const SizedBox();
          }
          return FloatingActionButton.extended(
            onPressed: () {
              NavigatorHelper.push(CartScreen());
            },
            backgroundColor: AppColors.primary,
            label: Text(
              "عرض السلة (${cartItems.length})",
              style: const TextStyle(color: Colors.white),
            ),
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
          );
        },
      ),
    );
  }

  Widget _buildMealCard(BuildContext context, MealEntity meal) {
    return BlocBuilder<CartCubit, List<CartEntity>>(
      builder: (context, cartItems) {
        final cartItem = cartItems.firstWhere(
          (item) => item.meal.id == meal.id,
          orElse: () => CartEntity(meal: meal, quantity: 0),
        );

        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    child: Image.network(
                      meal.imageUrl,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 150,
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.fastfood,
                            size: 50,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "${meal.price} ريال",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      meal.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      meal.description,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    if (cartItem.quantity > 0)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        textDirection: TextDirection.rtl,
                        children: [
                          IconButton(
                            onPressed: () {
                              context.read<CartCubit>().updateQuantity(
                                meal.id,
                                cartItem.quantity - 1,
                              );
                            },
                            icon: const Icon(
                              Icons.remove_circle,
                              color: AppColors.primary,
                            ),
                          ),
                          Text(
                            cartItem.quantity.toString(),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<CartCubit>().updateQuantity(
                                meal.id,
                                cartItem.quantity + 1,
                              );
                            },
                            icon: const Icon(
                              Icons.add_circle,
                              color: AppColors.primary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "${(meal.price * cartItem.quantity).toStringAsFixed(1)} ريال",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      )
                    else
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<CartCubit>().addToCart(meal);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            "أضف إلى السلة",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
