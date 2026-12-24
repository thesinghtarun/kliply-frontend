import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/icon_const.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/ui/widgets/quick_tool_tile.dart';

class StudioController extends GetxController {
  List<QuickToolItem> quickTools = [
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
}
