import 'package:aid_chat/mobile_settings.dart';
import 'package:flutter/material.dart';
import 'package:aid_chat/utils/app_colors.dart';
import 'package:aid_chat/utils/app_texts.dart';
import 'package:aid_chat/utils/custom_svg.dart';
import 'package:get/get.dart';

class Mobile extends StatefulWidget {
  const Mobile({super.key});

  @override
  State<Mobile> createState() => _MobileState();
}

class _MobileState extends State<Mobile> {
  List<Widget> messages = [];
  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    getMessages();
  }

  @override
  Widget build(BuildContext context) {
    getMessages();
    return Scaffold(
      drawer: Drawer(
        backgroundColor: AppColors.white,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 24),
            child: Column(
              spacing: 24,
              children: [
                options("assets/icons/new_chat.svg", "New Chat"),
                Container(
                  width: double.infinity,
                  height: 1,
                  color: AppColors.gray.shade600,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        for (int i = 0; i < 20; i++)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: 16,
                              right: 24,
                            ),
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.blue[50],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    "Chat Name",
                                    style: AppTexts.tmdr.copyWith(
                                      color: AppColors.gray.shade600,
                                    ),
                                  ),
                                  Spacer(),
                                  SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: PopupMenuButton(
                                      padding: EdgeInsets.zero,
                                      iconColor: AppColors.gray.shade600,
                                      color: AppColors.white,
                                      elevation: 10,
                                      shadowColor: Colors.black,
                                      icon: CustomSvg(
                                        asset: "assets/icons/more.svg",
                                      ),
                                      itemBuilder: (context) {
                                        return [
                                          PopupMenuItem(
                                            child: options(
                                              "assets/icons/edit.svg",
                                              "Rename",
                                            ),
                                          ),
                                          PopupMenuItem(
                                            child: options(
                                              "assets/icons/delete.svg",
                                              "Delete",
                                            ),
                                          ),
                                        ];
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: AppColors.gray[50],
        surfaceTintColor: Colors.transparent,
        leading: DrawerButton(),
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => MobileSettings());
            },
            icon: Icon(Icons.settings),
          ),
        ],
        title: Text(
          "AIDCHAT",
          style: AppTexts.dmdr.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              reverse: true,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SafeArea(
                minimum: EdgeInsets.only(bottom: 20),
                bottom: false,
                child: Column(children: messages),
              ),
            ),
          ),
          inputField(),
        ],
      ),
    );
  }

  Container inputField() {
    return Container(
      height: 100,
      width: double.infinity,
      padding: EdgeInsets.only(left: 16, right: 16, top: 20),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.gray.shade200)),
      ),
      child: Row(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextField(
              focusNode: focusNode,
              maxLines: 3,
              cursorColor: AppColors.gray.shade900,
              onTapOutside: (event) {
                setState(() {
                  focusNode.unfocus();
                });
              },
              style: AppTexts.tsmm.copyWith(color: AppColors.gray.shade900),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintText: "Write your message",
                hintStyle: AppTexts.tsmr.copyWith(
                  color: AppColors.gray.shade300,
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.gray.shade900,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "Send",
              style: AppTexts.tsmm.copyWith(color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }

  void getMessages() {
    messages.clear();
    messages.addAll([
      recieveMessage("Hey, do you know what time is it where you are?"),
      sendMessage("t’s morning in Tokyo 😎"),
      recieveMessage("What does it look like in Japan?", hasNext: true),
      recieveMessage("Do you like it?", hasPrev: true),
      sendMessage("Absolutely loving it!", hasNext: true),
      recieveMessage("Hey, do you know what time is it where you are?"),
      sendMessage("t’s morning in Tokyo 😎"),
      recieveMessage("What does it look like in Japan?", hasNext: true),
      recieveMessage("Do you like it?", hasPrev: true),
      sendMessage("Absolutely loving it!", hasNext: true),
      recieveMessage("Hey, do you know what time is it where you are?"),
      sendMessage("t’s morning in Tokyo 😎"),
      recieveMessage("What does it look like in Japan?", hasNext: true),
      recieveMessage("Do you like it?", hasPrev: true),
      sendMessage("Absolutely loving it!", hasNext: true),
      recieveMessage("Hey, do you know what time is it where you are?"),
      sendMessage("t’s morning in Tokyo 😎"),
      recieveMessage("What does it look like in Japan?", hasNext: true),
      recieveMessage("Do you like it?", hasPrev: true),
      sendMessage("Absolutely loving it!", hasNext: true),
      recieveMessage("Hey, do you know what time is it where you are?"),
      sendMessage("t’s morning in Tokyo 😎"),
      recieveMessage("What does it look like in Japan?", hasNext: true),
      recieveMessage("Do you like it?", hasPrev: true),
      sendMessage("Absolutely loving it!", hasNext: true),
      recieveMessage("Hey, do you know what time is it where you are?"),
      sendMessage("t’s morning in Tokyo 😎"),
      recieveMessage("What does it look like in Japan?", hasNext: true),
      recieveMessage("Do you like it?", hasPrev: true),
      sendMessage("Absolutely loving it!", hasNext: true),
    ]);
  }

  Widget recieveMessage(
    String? messgae, {
    bool hasPrev = false,
    bool hasNext = false,
  }) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(top: hasPrev ? 4 : 20),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.gray.shade100,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(10),
              bottomRight: Radius.circular(10),
              bottomLeft: Radius.circular(10),
              topLeft: Radius.circular(hasPrev ? 10 : 0),
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              if (!hasPrev)
                Positioned(
                  left: -15.73,
                  top: -4,
                  child: Transform.flip(
                    flipX: true,
                    child: CustomSvg(
                      asset: "assets/icons/chat_pointer.svg",
                      color: AppColors.gray.shade100,
                    ),
                  ),
                ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      messgae ?? "",
                      style: AppTexts.tsmr.copyWith(
                        color: AppColors.gray.shade600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget sendMessage(
    String? messgae, {
    bool hasPrev = false,
    bool hasNext = false,
  }) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: EdgeInsets.only(top: hasPrev ? 4 : 20),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.gray.shade900,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
              bottomLeft: Radius.circular(10),
              topRight: Radius.circular(hasPrev ? 10 : 0),
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              if (!hasPrev)
                Positioned(
                  right: -15.73,
                  top: -4,
                  child: CustomSvg(
                    asset: "assets/icons/chat_pointer.svg",
                    color: AppColors.gray.shade900,
                  ),
                ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      messgae ?? "",
                      style: AppTexts.tsmr.copyWith(color: Color(0xffE6FEFB)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Row options(String asset, String text) {
    return Row(
      children: [
        CustomSvg(asset: asset, color: AppColors.gray.shade700, size: 24),
        const SizedBox(width: 16),
        Text(
          text,
          style: AppTexts.tmdr.copyWith(color: AppColors.gray.shade600),
        ),
      ],
    );
  }
}
