import 'package:asher_app_customer/core/helpers/navigator_helper.dart';
import 'package:asher_app_customer/core/helpers/sizer_hleper.dart';
import 'package:asher_app_customer/core/themes/app_colors.dart';
import 'package:asher_app_customer/features/cart/domain/entities/cart_entity.dart';
import 'package:asher_app_customer/features/cart/presentation/blocs/cubit/cart_cubit.dart';
import 'package:asher_app_customer/features/cart/presentation/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: const Color(0xFFF1F5F6),
      title: Container(
        margin: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_pin,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: SizerHelper.w(context, 1)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "التوصيل لـ",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(172, 92, 93, 93),
                            ),
                          ),
                          Row(
                            children: [
                              const Text(
                                "اختر موقعك",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color.fromARGB(172, 92, 93, 93),
                                ),
                              ),
                              Icon(
                                Icons.keyboard_arrow_down,
                                color: Color.fromARGB(172, 92, 93, 93),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            BlocBuilder<CartCubit, List<CartEntity>>(
              builder: (context, cartItems) {
             return  cartItems.isNotEmpty ?
                  InkWell(
                    onTap:() => NavigatorHelper.push(CartScreen()),
                    child: Badge(
                     
                            label:Text(cartItems.length.toString()) ,
                            child: const Icon(
                              Icons.shopping_cart,
                              size: 35,
                              color: AppColors.primary,
                            ),
                          ),
                  ): 
                        InkWell(
                           onTap:() => NavigatorHelper.push(CartScreen()),
                          child: const Icon(
                              Icons.shopping_cart,
                              size: 35,
                              color: AppColors.primary,
                            ),
                        );
              },
            ),
          ],
        ),
      ),
    );
  }
    @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}


