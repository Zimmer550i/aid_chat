import 'package:aid_chat/browser.dart';
import 'package:aid_chat/mobile.dart';
import 'package:flutter/material.dart';

class ResponsiveHandler extends StatelessWidget {
  const ResponsiveHandler({super.key});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).size.width >
        MediaQuery.of(context).size.height) {
      return Browser();
    } else {
      return Mobile();
    }
  }
}
