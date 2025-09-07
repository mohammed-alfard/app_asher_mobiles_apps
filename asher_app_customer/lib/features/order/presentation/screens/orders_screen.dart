// Orders Screen
import 'package:asher_app_customer/features/order/data/models/order_model.dart';
import 'package:asher_app_customer/features/order/presentation/blocs/cubit/orders_cubit.dart';
import 'package:asher_app_customer/features/order/presentation/widgets/empty_widget.dart';
import 'package:asher_app_customer/features/order/presentation/widgets/order_card_widget.dart';
import 'package:asher_app_customer/features/order/presentation/widgets/orders_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Load orders when screen initializes

    context.read<OrdersCubit>().loadOrdersCubit();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('طلباتي'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFE2652B),
          labelColor: const Color(0xFFE2652B),
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'الحالية'),
            Tab(text: 'السابقة'),
            Tab(text: 'ملغاة'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Current Orders Tab
          BlocBuilder<OrdersCubit, OrdersState>(
            builder: (context, state) {
              if (state is OrdersLoaded) {
                final currentOrders = state.orders
                    .where(
                      (order) =>
                          order.status == 'preparing' ||
                          order.status == 'on_the_way',
                    )
                    .toList();

                if (currentOrders.isEmpty) {
                  return EmptyWidget(
                    message: 'لا توجد طلبات حالية',
                    icon: Icons.shopping_bag_outlined,
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: currentOrders.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) =>
                      OrderCardWidget(order: currentOrders[index]),
                );
              } else {
                return const OrdersLoader();
              }
            },
          ),

          // Previous Orders Tab
          BlocBuilder<OrdersCubit, OrdersState>(
            builder: (context, state) {
              if (state is OrdersLoaded) {
                final previousOrders = state.orders
                    .where((order) => order.status == 'delivered')
                    .toList();

                if (previousOrders.isEmpty) {
                  return EmptyWidget(
                    message: 'لا توجد طلبات سابقة',
                    icon: Icons.history,
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: previousOrders.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) =>
                      OrderCardWidget(order: previousOrders[index]),
                );
              } else {
                return const OrdersLoader();
              }
            },
          ),

          // Cancelled Orders Tab
          BlocBuilder<OrdersCubit, OrdersState>(
            builder: (context, orders) {
              if (orders is OrdersLoaded) {
                final cancelledOrders = orders.orders
                    .where((order) => order.status == 'cancelled')
                    .toList();

                if (cancelledOrders.isEmpty) {
                  return EmptyWidget(
                    message: 'لا توجد طلبات ملغاة',
                    icon: Icons.cancel_outlined,
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: cancelledOrders.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) =>
                      OrderCardWidget(order: cancelledOrders[index]),
                );
              } else {
                return const OrdersLoader();
              }
            },
          ),
        ],
      ),
    );
  }
}

// Order Card Widget
