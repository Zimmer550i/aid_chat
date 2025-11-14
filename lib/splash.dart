import 'package:aid_chat/responsive_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 1), () {
        Get.off(
          () => ResponsiveHandler(),
          transition: Transition.fadeIn,
          duration: Duration(seconds: 1),
        );
      });
    });
    return Scaffold(
      backgroundColor: Color(0xff060638),
      body: Center(
        child: Image.asset(
          "assets/splash.png",
          height: MediaQuery.of(context).size.height / 2,
        ),
      ),
    );
  }
}
