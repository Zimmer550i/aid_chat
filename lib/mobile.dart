import 'package:aid_chat/controllers/chat_controller.dart';
import 'package:aid_chat/mobile_settings.dart';
import 'package:aid_chat/models/message_model.dart';
import 'package:flutter/material.dart';
import 'package:aid_chat/utils/app_colors.dart';
import 'package:aid_chat/utils/app_texts.dart';
import 'package:aid_chat/utils/custom_svg.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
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
  final rename = TextEditingController();
  FocusNode focusNode = FocusNode();
  String? editingSession;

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
      drawer: drawer(context),
      appBar: AppBar(
        backgroundColor: AppColors.gray[50],
        surfaceTintColor: Colors.transparent,
        leading: Builder(
          builder: (context) {
            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                editingSession = null;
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
      body: Stack(
        children: [
          Positioned.fill(
            child: Obx(() {
              final messages = getMessages(chat.messages);
              if (messages == null) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Ask something AID Related or from the Documents you provided",
                        textAlign: TextAlign.center,
                        style: AppTexts.tlgr.copyWith(
                          color: AppColors.gray.shade500,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return SingleChildScrollView(
                reverse: true,
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: SafeArea(
                  minimum: EdgeInsets.only(bottom: 120),
                  child: Column(children: messages),
                ),
              );
            }),
          ),
          Positioned(bottom: 12, left: 20, right: 20, child: inputField()),
        ],
      ),
    );
  }

  Drawer drawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 24),
          child: Obx(
            () => Column(
              spacing: 24,
              children: [
                GestureDetector(
                  onTap: () {
                    chat.createSession().then((message) {
                      if (message != "success") {
                        Get.snackbar("Error Occured", message);
                      }
                    });
                    Navigator.pop(context);
                  },
                  child: options("assets/icons/new_chat.svg", "New Chat"),
                ),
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
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                                chat.getSessionHistory(i.sessionId).then((val) {
                                  if (val != "success") {
                                    Get.snackbar("Error Occured", val);
                                  }
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: chat.sessionId.value == i.sessionId
                                      ? AppColors.blue[50]
                                      : AppColors.gray[50],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    editingSession == i.sessionId
                                        ? Expanded(
                                            child: TextField(
                                              autofocus: true,
                                              decoration: InputDecoration(
                                                isDense: true,
                                                border: InputBorder.none,
                                              ),
                                            ),
                                          )
                                        : Text(
                                            i.title,
                                            style: AppTexts.tmdr.copyWith(
                                              color: AppColors.gray.shade600,
                                            ),
                                          ),

                                    if (editingSession == i.sessionId)
                                      InkWell(
                                        onTap: () {
                                          chat
                                              .renameSession(
                                                i.sessionId,
                                                rename.text,
                                              )
                                              .then((message) {
                                                if (message != "success") {
                                                  Get.snackbar(
                                                    "Error Occured",
                                                    message,
                                                  );
                                                }
                                              });

                                          setState(() {
                                            editingSession = null;
                                          });
                                        },
                                        child: Icon(Icons.check_rounded),
                                      ),
                                    if (editingSession == i.sessionId)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 8.0,
                                        ),
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              editingSession = null;
                                            });
                                          },
                                          child: Icon(Icons.close_rounded),
                                        ),
                                      ),
                                    if (editingSession != i.sessionId)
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
                                                onTap: () {
                                                  setState(() {
                                                    editingSession =
                                                        i.sessionId;
                                                    rename.text = i.title;
                                                  });
                                                },
                                                child: options(
                                                  "assets/icons/edit.svg",
                                                  "Rename",
                                                ),
                                              ),
                                              PopupMenuItem(
                                                onTap: () => chat
                                                    .deleteSession(i.sessionId)
                                                    .then((message) {
                                                      if (message !=
                                                          "success") {
                                                        Get.snackbar(
                                                          "Error Occurred",
                                                          message,
                                                        );
                                                      }
                                                    }),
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
    );
  }

  Widget inputField() {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.blue[25],
          borderRadius: BorderRadius.all(Radius.circular(99)),
          border: Border.all(color: AppColors.gray.shade100),
        ),
        child: Row(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(),
            Expanded(
              child: TextField(
                controller: text,
                focusNode: focusNode,
                cursorColor: AppColors.gray.shade900,
                maxLines: 1,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
                inputFormatters: [
                  FilteringTextInputFormatter.deny(RegExp(r'[\n]')),
                ],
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
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: AppColors.gray.shade700,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(Icons.send_rounded, color: AppColors.gray[25]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget>? getMessages(List<MessageModel>? data) {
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

    if (messages.isEmpty) {
      return null;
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
                        ? MarkdownBody(
                            data: messgae,
                            styleSheet: MarkdownStyleSheet(
                              p: AppTexts.tsmr.copyWith(
                                color: AppColors.gray.shade600,
                              ),
                              strong: AppTexts.tsmb.copyWith(
                                color: AppColors.gray.shade700,
                              ),
                              listBullet: AppTexts.tsmr.copyWith(
                                color: AppColors.gray.shade900,
                              ),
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
