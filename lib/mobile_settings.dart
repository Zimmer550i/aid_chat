import 'dart:io';

import 'package:aid_chat/controllers/ai_controller.dart';
import 'package:aid_chat/models/document_model.dart';
import 'package:aid_chat/utils/app_colors.dart';
import 'package:aid_chat/utils/app_texts.dart';
import 'package:aid_chat/utils/custom_svg.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MobileSettings extends StatefulWidget {
  const MobileSettings({super.key});

  @override
  State<MobileSettings> createState() => _MobileSettingsState();
}

class _MobileSettingsState extends State<MobileSettings> {
  final ai = Get.find<AiController>();
  List<File> files = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ai.getDocs().then((message) {
        if (message != "success") {
          Get.snackbar("Error Occured", message);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.gray[25],
        surfaceTintColor: Colors.transparent,
        title: Text("Train AI", style: AppTexts.dxsm),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SafeArea(
          child: Obx(
            () => Column(
              spacing: 12,
              children: [
                const SizedBox(height: 24),
                Center(
                  child: GestureDetector(
                    onTap: () async {
                      final temp = await FilePicker.platform.pickFiles(
                        allowMultiple: true,
                        type: FileType.custom,
                        allowedExtensions: ["pdf", "docx", "txt"],
                      );

                      if (temp != null) {
                        setState(() {
                          files.addAll(
                            temp.paths
                                .where((p) => p != null)
                                .map((p) => File(p!)),
                          );
                        });
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.gray.shade300,
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          CustomSvg(
                            asset: "assets/icons/upload.svg",
                            color: AppColors.gray,
                          ),
                          Text(
                            "Upload Files",
                            style: AppTexts.tmdm.copyWith(
                              color: AppColors.gray.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(),
                for (int i = 0; i < files.length; i++)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: AppColors.gray.shade200),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          files.elementAt(i).path.split('/').last,
                          style: AppTexts.tmdm,
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              files.removeAt(i);
                            });
                          },
                          child: CustomSvg(
                            asset: "assets/icons/delete.svg",
                            color: AppColors.red,
                          ),
                        ),
                      ],
                    ),
                  ),

                if (files.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      for (var i in files) {
                        ai.uploadDocs(i).then((message) {
                          if (message != "success") {
                            Get.snackbar("Error Occured", message);
                          }
                        });
                      }
                      setState(() {
                        files.clear();
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.gray.shade700,
                      ),
                      child: ai.uploading.value
                          ? CircularProgressIndicator(color: AppColors.gray[25])
                          : Text(
                              "Upload",
                              style: AppTexts.tlgs.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                    ),
                  ),

                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Files AI trained on:", style: AppTexts.tlgm),
                ),
                const SizedBox(),
                if (ai.isLoading.value)
                  CircularProgressIndicator(color: AppColors.gray.shade700),
                for (var i in ai.docs) docWidget(i),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container docWidget(DocumentModel i) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.gray.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(i.filename, style: AppTexts.tmdm),
          GestureDetector(
            onTap: () {
              final snackbar = Get.snackbar("Test", "This should appear");
              Get.showSnackbar(snackbar.snackbar);
              ai.deleteDoc(i.docId).then((message) {
                if (message != "success") {
                  Get.snackbar("Error Occured", message);
                }
              });
            },
            child: CustomSvg(
              asset: "assets/icons/delete.svg",
              color: AppColors.red,
            ),
          ),
        ],
      ),
    );
  }
}
