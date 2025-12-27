import 'package:flutter/material.dart';

import 'package:vasantham/theme/colors.dart';
import 'package:vasantham/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.lightGrey,
        useMaterial3: true,
      ),
    );
  }
}
