import 'package:flutter/material.dart';
import 'package:lesson_18_month_2/core/router/routers.dart';
import 'package:lesson_18_month_2/features/feature/pages/home_page.dart';

void main() {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

