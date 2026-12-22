import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:kliply/controller/home_screen_controller.dart';
import 'package:kliply/static/app_color.dart';
import 'package:kliply/static/app_style.dart';
import 'package:kliply/ui/tabs/home_tab.dart';
import 'package:kliply/ui/tabs/projects_tab.dart';
import 'package:kliply/ui/tabs/settings_tsb.dart';
import 'package:kliply/ui/tabs/studio_tab.dart';

class HomeScreen extends GetView<HomeScreenController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => Stack(
          children: [
            IndexedStack(
              index: controller.selectedIndex.value,
              children: const [
                HomeTab(),
                StudioTab(),
                ProjectsTab(),
                SettingsTab(),
              ],
            ),

            Positioned(
              left: 20,
              right: 20,
              bottom: 12,
              child: SafeArea(
                top: false,
                child: _FloatingBottomNav(
                  selectedIndex: controller.selectedIndex.value,
                  onTap: controller.changeTabIndex,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _FloatingBottomNav({required this.selectedIndex, required this.onTap});

  static const Color navColor = AppColor.navSurface;
  static const Color selectedColor = AppColor.navSelected;

  static const List<IconData> icons = [
    Icons.home_rounded,
    Icons.auto_awesome_rounded,
    Icons.folder_rounded,
    Icons.settings_rounded,
  ];

  static const List<String> labels = ['Home', 'Studio', 'Projects', 'Settings'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: navColor,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: AppColor.ink.withAlpha(18), width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withAlpha(45),
            blurRadius: 25,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: List.generate(icons.length, (index) {
          final isSelected = selectedIndex == index;

          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: isSelected ? selectedColor : AppColor.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icons[index],
                      size: 22,
                      color: isSelected
                          ? AppColor.ink
                          : AppColor.ink.withAlpha(153),
                    ),

                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: isSelected
                          ? Padding(
                              padding: const EdgeInsets.only(left: 7),
                              child: Text(
                                labels[index],
                                style: AppStyle.label.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.ink,
                                ),
                              ),
                            )
                          : const SizedBox(width: 0),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
