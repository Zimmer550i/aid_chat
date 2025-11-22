import 'package:aid_chat/controllers/ai_controller.dart';
import 'package:aid_chat/controllers/chat_controller.dart';
// ignore: unused_import
import 'package:aid_chat/mobile.dart';
// ignore: unused_import
import 'package:aid_chat/mobile_experimental.dart';
import 'package:aid_chat/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  Get.put(ChatController());
  Get.put(AiController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AIDCHAT',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: AppColors.gray[25],
      ),
      home: const Mobile(),
    );
  }
}
