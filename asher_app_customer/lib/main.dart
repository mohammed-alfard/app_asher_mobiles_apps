import 'package:asher_app_customer/core/constants.dart';
import 'package:asher_app_customer/core/themes/light_theme.dart';
import 'package:asher_app_customer/features/auth/presentation/blocs/auth_cubit_cubit.dart';
import 'package:asher_app_customer/features/cart/presentation/blocs/cubit/cart_cubit.dart';
import 'package:asher_app_customer/features/home/presentation/blocs/home_cubit.dart';
import 'package:asher_app_customer/features/order/presentation/blocs/cubit/orders_cubit.dart';

import 'package:asher_app_customer/features/primary/presentation/blocs/primary_bloc.dart';
import 'package:asher_app_customer/features/primary/presentation/screens/primary_screen.dart';
import 'package:asher_app_customer/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => PrimaryBloc()),
        BlocProvider(create: (context) => HomeCubit()),
        BlocProvider<AuthCubitCubit>(create:(context) => AuthCubitCubit(),),
                BlocProvider(
          create: (context) => CartCubit(),
        ),
        BlocProvider(create:(context) => OrdersCubit(),)
      ],
      child: MaterialApp(
         navigatorKey: Constants.navigateKey,
            localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          locale: const Locale('ar', ''), // Set the desired locale here
          supportedLocales: S.delegate.supportedLocales,
          theme: lightTheme,
          debugShowCheckedModeBanner: false,
        home: PrimaryScreen(),
      ),
    );
  }
}
