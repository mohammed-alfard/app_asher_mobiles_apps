// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:asher_app_customer/features/customer/blocs/home_floating_bloc/home_floating_bloc.dart';

// class GeneratedRouter {
//   Route<dynamic> genetaredRoute(RouteSettings settings) {
//     final HomeFloatingBloc navigationMenuBloc = HomeFloatingBloc();

//     switch (settings.name) {
//       case '/':
//         return MaterialPageRoute(
//           builder: (_) => BlocProvider<HomeFloatingBloc>.value(
//             value: navigationMenuBloc,
//             // child: const SplashScreen(),
//           ),
//         );

//       default:
//         return _errorRouter();
//     }
//   }

//   static Route _errorRouter() {
//     return MaterialPageRoute(
//       builder: (_) {
//         return Scaffold(
//           appBar: AppBar(title: const Text("Error Router")),
//           body: const Center(child: Text("")),
//         );
//       },
//     );
//   }
// }
