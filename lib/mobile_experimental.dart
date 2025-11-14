import 'package:aid_chat/utils/app_colors.dart';
import 'package:aid_chat/utils/app_texts.dart';
import 'package:aid_chat/utils/custom_svg.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class MobileExperimental extends StatefulWidget {
  const MobileExperimental({super.key});

  @override
  State<MobileExperimental> createState() => _MobileExperimentalState();
}

class _MobileExperimentalState extends State<MobileExperimental> {
  bool drawerOpened = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff060638),
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 1,
              child: Image.asset("assets/bg.jpg", fit: BoxFit.cover),
            ),
          ),
          Positioned.fill(
            child: LiquidGlassLayer(
              settings: LiquidGlassSettings(
                blur: 5,
                // ambientStrength: 1,
                // refractiveIndex: 3,
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Builder(
                            builder: (context) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    drawerOpened = !drawerOpened;
                                  });
                                },
                                child: LiquidGlass(
                                  shape: LiquidOval(),
                                  child: SizedBox(
                                    height: 48,
                                    width: 48,
                                    child: Icon(
                                      Icons.menu_rounded,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          Expanded(
                            child: Center(
                              child: LiquidGlass(
                                shape: LiquidRoundedRectangle(borderRadius: 99),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Text(
                                    "Aid Chat",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          LiquidGlass(
                            shape: LiquidOval(),
                            child: SizedBox(
                              height: 48,
                              width: 48,
                              child: Icon(
                                Icons.person_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: LiquidGlass(
                        shape: LiquidRoundedRectangle(borderRadius: 99),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 6,
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  style: AppTexts.tlgm.copyWith(
                                    color: AppColors.gray[50],
                                  ),
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              LiquidGlass(
                                shape: LiquidOval(),
                                child: SizedBox(
                                  height: 48,
                                  width: 48,
                                  child: Icon(
                                    Icons.send_rounded,
                                    color: Colors.white,
                                  ),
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
          ),
          if (drawerOpened)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    drawerOpened = false;
                  });
                },
              ),
            ),
          AnimatedPositioned(
            duration: Duration(milliseconds: 300),
            left: drawerOpened ? -10 : -260,
            top: 0,
            bottom: 0,
            width: 260,
            child: LiquidGlassLayer(
              settings: LiquidGlassSettings(
                ambientStrength: 3,
                refractiveIndex: 3,
                saturation: 0.8,
                chromaticAberration: 1,
              ),
              child: LiquidGlass(
                shape: LiquidRoundedRectangle(borderRadius: 4),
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
                                              iconColor:
                                                  AppColors.gray.shade600,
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
          ),
        ],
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
