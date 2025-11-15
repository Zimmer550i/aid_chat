import 'package:aid_chat/controllers/chat_controller.dart';
import 'package:aid_chat/mobile_settings.dart';
import 'package:aid_chat/models/message_model.dart';
import 'package:flutter/material.dart';
import 'package:aid_chat/utils/app_colors.dart';
import 'package:aid_chat/utils/app_texts.dart';
import 'package:aid_chat/utils/custom_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class Mobile extends StatefulWidget {
  const Mobile({super.key});

  @override
  State<Mobile> createState() => _MobileState();
}

class _MobileState extends State<Mobile> {
  final chat = Get.find<ChatController>();
  final text = TextEditingController();
  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
  }

  void onSend() async {
    final message = text.text;
    text.clear();
    await chat.sendMessage(message).then((val) {
      if (val != "success") {
        Get.snackbar("Error occured", val);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // getMessages();
    return Scaffold(
      drawer: Drawer(
        backgroundColor: AppColors.white,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 24),
            child: Obx(
              () => Column(
                spacing: 24,
                children: [
                  options("assets/icons/new_chat.svg", "New Chat"),
                  Container(
                    width: double.infinity,
                    height: 1,
                    color: AppColors.gray.shade600,
                  ),
                  if (chat.fetchingChat.value)
                    CircularProgressIndicator(color: AppColors.gray.shade700),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          for (var i in chat.sessions)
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
                                      i.title,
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
      ),
      appBar: AppBar(
        backgroundColor: AppColors.gray[50],
        surfaceTintColor: Colors.transparent,
        leading: Builder(
          builder: (context) {
            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                Scaffold.of(context).openDrawer();
                chat.getSessions().then((val) {
                  if (val != "success") {
                    Get.snackbar("Error Occured", val);
                  }
                });
              },
              child: Icon(Icons.menu_rounded),
            );
          },
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => MobileSettings());
            },
            icon: Icon(Icons.settings),
          ),
        ],
        title: Text("AIDCHAT", style: AppTexts.dxsm),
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
                child: Obx(
                  () => Column(
                    children: getMessages(chat.messages[chat.sessionId.value]),
                  ),
                ),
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
              controller: text,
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
          GestureDetector(
            onTap: onSend,
            child: Container(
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
          ),
        ],
      ),
    );
  }

  List<Widget> getMessages(List<MessageModel>? data) {
    List<Widget> messages = [];
    if (data == null) {
      messages.addAll([
        if (chat.temporaryMessage.value != null)
          sendMessage(chat.temporaryMessage.value?.content),
      ]);
    }

    for (int i = 0; i < data!.length; i++) {
      final val = data[i];
      if (val.role == "user") {
        messages.add(sendMessage(val.content));
      } else {
        messages.add(recieveMessage(val.content));
      }
    }

    if (chat.aiReplying.value) {
      messages.add(recieveMessage(null));
    }

    return messages;
  }

  Widget recieveMessage(
    String? messgae, {
    bool hasPrev = false,
    bool hasNext = false,
  }) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(top: hasPrev ? 4 : 20, right: 20),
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
                    child: messgae != null
                        ? Text(
                            messgae,
                            style: AppTexts.tsmr.copyWith(
                              color: AppColors.gray.shade600,
                            ),
                          )
                        : Lottie.asset("assets/typing.json", height: 32),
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
