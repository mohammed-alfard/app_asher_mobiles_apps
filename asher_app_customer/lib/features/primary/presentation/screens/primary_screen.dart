import 'package:asher_app_customer/core/themes/app_colors.dart';
import 'package:asher_app_customer/features/auth/presentation/screens/login_screen.dart';
import 'package:asher_app_customer/features/chat/presentation/screens/chat_list_screen.dart';
import 'package:asher_app_customer/features/home/presentation/screens/home_screen.dart';
import 'package:asher_app_customer/features/order/presentation/screens/orders_screen.dart';
import 'package:asher_app_customer/features/primary/presentation/blocs/primary_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class PrimaryScreen extends StatefulWidget {
  const PrimaryScreen({super.key});

  @override
  State<PrimaryScreen> createState() => _PrimaryScreenState();
}

class _PrimaryScreenState extends State<PrimaryScreen> {
  List<BottomNavigationBarItem> navItme = const <BottomNavigationBarItem>[
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئسية"),
    BottomNavigationBarItem(icon: Icon(Icons.request_page), label: "الطلبات"),
    BottomNavigationBarItem(icon: Icon(Icons.chat_outlined), label: "الدردشات"),
    BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "المزيد"),
  ];

  List<Widget> navScreen = <Widget>[
    HomeScreen(),
    OrdersScreen(),
    ChatListScreen(),

    // OTPverificationScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocConsumer<PrimaryBloc, PrimaryState>(
          builder: (context, state) {
            return Scaffold(
              body: Center(child: navScreen.elementAt(state.tabIndex)),
              bottomNavigationBar: SafeArea(
                child: Container(
                  height: 60,
                  margin: const EdgeInsets.only(
                    bottom: 10,
                    left: 10,
                    right: 10,
                  ),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(
                          255,
                          208,
                          208,
                          208,
                        ).withOpacity(0.2), // Shadow color
                        spreadRadius: 5, // Spread of the shadow
                        blurRadius: 10, // Blur effect
                        offset: const Offset(0, -4), // Position of the shadow
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: BottomNavigationBar(
                        backgroundColor: AppColors.primary,
                        items: navItme,
                        currentIndex: state.tabIndex,
                        onTap: (value) {
                          BlocProvider.of<PrimaryBloc>(
                            context,
                          ).add(TabChangeEvent(tabIndex: value));
                        },
                        type: BottomNavigationBarType.fixed,
                        selectedIconTheme: const IconThemeData(size: 25.0),
                        unselectedIconTheme: const IconThemeData(size: 20.0),
                        selectedLabelStyle: const TextStyle(fontSize: 13.0),
                        unselectedLabelStyle: const TextStyle(fontSize: 11.0),
                        selectedItemColor: Colors.white,
                        unselectedItemColor: const Color.fromARGB(
                          255,
                          223,
                          223,
                          223,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          listener: (context, state) {
            if (state is PrimaryInitial) {
              showLoginScreen(context);
            }
          },
        ),
      ],
    );
  }
}
