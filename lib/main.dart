import 'package:aid_chat/mobile.dart';
import 'package:aid_chat/utils/app_colors.dart';
// import 'package:aid_chat/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'AIDCHAT',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: AppColors.gray[25],
      ),
      home: const Mobile(),
    );
  }
}
