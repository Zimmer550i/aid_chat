import 'package:aid_chat/controllers/chat_controller.dart';
import 'package:aid_chat/mobile.dart';
// import 'package:aid_chat/mobile_experimental.dart';
import 'package:aid_chat/utils/app_colors.dart';
// import 'package:aid_chat/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  Get.put(ChatController());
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
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: AppColors.gray[25],
      ),
      home: const Mobile(),
    );
  }
}
