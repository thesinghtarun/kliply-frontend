import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/icon_const.dart';
import 'package:kliply/const/image_const.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/controller/home_screen_controller.dart';
import 'package:kliply/controller/tabs/projects_controller.dart';
import 'package:kliply/ui/widgets/feature_banner_card.dart';
import 'package:kliply/ui/widgets/quick_tool_tile.dart';

class HomeController extends GetxController {
  static const int _initialBannerPage = 5000;

  late final HomeScreenController _homeScreenController;
  late final ProjectsController _projectsController;

  final PageController bannerPageController = PageController(
    initialPage: _initialBannerPage,
  );
  final RxInt currentBannerIndex = 0.obs;
  Timer? _bannerAutoScrollTimer;

  @override
  void onInit() {
    super.onInit();
    _homeScreenController = Get.find<HomeScreenController>();
    _projectsController = Get.find<ProjectsController>();
    startBannerAutoScroll();
  }

  final List<FeatureBannerItem> featureBanners = const [
    FeatureBannerItem(
      title: StringConst.bannerLanguageTitle,
      subtitle: StringConst.bannerLanguageSubtitle,
      imagePath: ImageConst.autoTranslate,
      icon: IconConst.globe,
      gradient: AppColor.bannerLanguageGradient,
      iconBgColor: AppColor.bannerLanguageIconBg,
      iconColor: AppColor.bannerLanguageIcon,
    ),
    FeatureBannerItem(
      title: StringConst.bannerCaptionTitle,
      subtitle: StringConst.bannerCaptionSubtitle,
      imagePath: ImageConst.autoCaption,
      icon: IconConst.captions,
      gradient: AppColor.bannerCaptionGradient,
      iconBgColor: AppColor.bannerCaptionIconBg,
      iconColor: AppColor.bannerCaptionIcon,
    ),
    FeatureBannerItem(
      title: StringConst.bannerReframeTitle,
      subtitle: StringConst.bannerReframeSubtitle,
      imagePath: ImageConst.autoFrame,
      icon: IconConst.crop,
      gradient: AppColor.bannerReframeGradient,
      iconBgColor: AppColor.bannerReframeIconBg,
      iconColor: AppColor.bannerReframeIcon,
    ),
    FeatureBannerItem(
      title: StringConst.bannerThumbnailTitle,
      subtitle: StringConst.bannerThumbnailSubtitle,
      imagePath: ImageConst.autoThumbnail,
      icon: IconConst.image,
      gradient: AppColor.bannerThumbnailGradient,
      iconBgColor: AppColor.bannerThumbnailIconBg,
      iconColor: AppColor.bannerThumbnailIcon,
    ),
    FeatureBannerItem(
      title: StringConst.bannerAutoEditTitle,
      subtitle: StringConst.bannerAutoEditSubtitle,
      imagePath: ImageConst.autoEdit,
      icon: IconConst.magic,
      gradient: AppColor.bannerAutoEditGradient,
      iconBgColor: AppColor.bannerAutoEditIconBg,
      iconColor: AppColor.bannerAutoEditIcon,
    ),
  ];

  final List<QuickToolItem> quickTools = const [
    QuickToolItem(
      title: StringConst.captions,
      subtitle: StringConst.captionsSubtitle,
      icon: IconConst.captions,
      gradient: AppColor.captionsGradient,
    ),
    QuickToolItem(
      title: StringConst.reframe,
      subtitle: StringConst.reframeSubtitle,
      icon: IconConst.crop,
      gradient: AppColor.reframeGradient,
    ),
    QuickToolItem(
      title: StringConst.audio,
      subtitle: StringConst.audioSubtitle,
      icon: IconConst.musicDouble,
      gradient: AppColor.audioGradient,
    ),
    QuickToolItem(
      title: StringConst.thumbnail,
      subtitle: StringConst.thumbnailSubtitle,
      icon: IconConst.image,
      gradient: AppColor.thumbnailGradient,
    ),
    QuickToolItem(
      title: StringConst.magicEditor,
      subtitle: StringConst.magicEditorSubtitle,
      icon: IconConst.magic,
      gradient: AppColor.magicEditorGradient,
    ),
  ];

  List<dynamic> get recentProjects =>
      _projectsController.projects.take(3).toList();

  void startBannerAutoScroll() {
    _bannerAutoScrollTimer?.cancel();
    _bannerAutoScrollTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) {
        if (!bannerPageController.hasClients) return;
        final nextPage =
            (bannerPageController.page?.round() ?? _initialBannerPage) + 1;
        bannerPageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  void stopBannerAutoScroll() {
    _bannerAutoScrollTimer?.cancel();
    _bannerAutoScrollTimer = null;
  }

  void onBannerPageChanged(int index) {
    currentBannerIndex.value = index % featureBanners.length;
  }

  void openStudioTab() {
    _homeScreenController.changeTabIndex(1);
  }

  void openProjectsTab() {
    _homeScreenController.changeTabIndex(2);
  }

  @override
  void onClose() {
    stopBannerAutoScroll();
    bannerPageController.dispose();
    super.onClose();
  }
}
