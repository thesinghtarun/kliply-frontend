import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kliply/const/app_color.dart';
import 'package:kliply/const/app_style.dart';
import 'package:kliply/const/icon_const.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/controller/feedback_controller.dart';

class FeedbackScreen extends GetView<FeedbackController> {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.lightBackground,
      appBar: AppBar(
        backgroundColor: AppColor.lightBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: Get.back,
          icon: Icon(
            IconConst.back,
            size: 22.sp,
            color: AppColor.lightText,
          ),
        ),
        title: Text(
          StringConst.feedbackTitle,
          style: AppStyle.title.copyWith(color: AppColor.lightText),
        ),
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.translucent,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 28.h),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _FeedbackHeaderCard(),
                  SizedBox(height: 22.h),
                  Text(
                    StringConst.feedbackCategoryLabel,
                    style: AppStyle.title.copyWith(
                      fontSize: 16.sp,
                      color: AppColor.lightText,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Obx(
                    () => Column(
                      children: [
                        for (int i = 0;
                            i < controller.feedbackOptions.length;
                            i++) ...[
                          _FeedbackOptionTile(
                            label: controller.feedbackOptions[i],
                            isSelected: controller.selectedOption.value ==
                                controller.feedbackOptions[i],
                            onTap: () => controller.selectOption(
                              controller.feedbackOptions[i],
                            ),
                          ),
                          if (i < controller.feedbackOptions.length - 1)
                            SizedBox(height: 10.h),
                        ],
                      ],
                    ),
                  ),
                  Obx(
                    () => AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      child: controller.isOtherSelected
                          ? Padding(
                              padding: EdgeInsets.only(top: 12.h),
                              child: TextFormField(
                                controller: controller.otherController,
                                validator: controller.validateOtherField,
                                textInputAction: TextInputAction.next,
                                style: AppStyle.body.copyWith(
                                  color: AppColor.lightText,
                                ),
                                decoration: _inputDecoration(
                                  hintText: StringConst.feedbackOtherHint,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                  SizedBox(height: 22.h),
                  Text(
                    StringConst.feedbackSuggestionsLabel,
                    style: AppStyle.title.copyWith(
                      fontSize: 15.sp,
                      color: AppColor.lightText,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  TextFormField(
                    controller: controller.suggestionsController,
                    minLines: 3,
                    maxLines: 3,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    style: AppStyle.body.copyWith(color: AppColor.lightText),
                    decoration: _inputDecoration(
                      hintText: StringConst.feedbackSuggestionsHint,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    StringConst.feedbackContactLabel,
                    style: AppStyle.title.copyWith(
                      fontSize: 15.sp,
                      color: AppColor.lightText,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  TextFormField(
                    controller: controller.contactController,
                    maxLines: 1,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    style: AppStyle.body.copyWith(color: AppColor.lightText),
                    decoration: _inputDecoration(
                      hintText: StringConst.feedbackContactHint,
                      prefixIcon: Icon(
                        IconConst.message,
                        size: 18.sp,
                        color: AppColor.muted,
                      ),
                    ),
                  ),
                  SizedBox(height: 28.h),
                  Obx(
                    () => _FeedbackSubmitButton(
                      isLoading: controller.isSubmitting.value,
                      onTap: controller.submitFeedback,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    Widget? prefixIcon,
  }) {
    final OutlineInputBorder baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14.r),
      borderSide: BorderSide(color: AppColor.dotInactive, width: 1.w),
    );

    return InputDecoration(
      hintText: hintText,
      hintStyle: AppStyle.bodyMuted,
      prefixIcon: prefixIcon,
      filled: true,
      fillColor: AppColor.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      border: baseBorder,
      enabledBorder: baseBorder,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: AppColor.purple, width: 1.5.w),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: AppColor.error, width: 1.2.w),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: AppColor.error, width: 1.5.w),
      ),
      errorStyle: AppStyle.label.copyWith(color: AppColor.error),
    );
  }
}

class _FeedbackHeaderCard extends StatelessWidget {
  const _FeedbackHeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColor.dotInactive, width: 1.w),
      ),
      child: Row(
        children: [
          Container(
            width: 46.w,
            height: 46.w,
            decoration: BoxDecoration(
              color: AppColor.softPurple,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              IconConst.message,
              size: 22.sp,
              color: AppColor.purple,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StringConst.feedbackHeader,
                  style: AppStyle.title.copyWith(
                    fontSize: 17.sp,
                    color: AppColor.lightText,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  StringConst.feedbackSubheader,
                  style: AppStyle.bodyMuted.copyWith(fontSize: 12.5.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackOptionTile extends StatelessWidget {
  const _FeedbackOptionTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.softPurple : AppColor.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? AppColor.purple : AppColor.dotInactive,
            width: isSelected ? 1.5.w : 1.w,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppStyle.body.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? AppColor.purple : AppColor.lightText,
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22.w,
              height: 22.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColor.purple : AppColor.transparent,
                border: Border.all(
                  color: isSelected ? AppColor.purple : AppColor.dotInactive,
                  width: 1.5.w,
                ),
              ),
              child: isSelected
                  ? Icon(
                      IconConst.check,
                      size: 13.sp,
                      color: AppColor.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackSubmitButton extends StatelessWidget {
  const _FeedbackSubmitButton({
    required this.onTap,
    required this.isLoading,
  });

  final VoidCallback onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 52.h,
      decoration: BoxDecoration(
        gradient: AppColor.aiGradient,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.purple.withAlpha(65),
            blurRadius: 14.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: Material(
        color: AppColor.transparent,
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 22.w,
                    height: 22.w,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2.4,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColor.white),
                    ),
                  )
                : Text(
                    StringConst.feedbackButton,
                    style: AppStyle.button.copyWith(
                      fontSize: 16.sp,
                      color: AppColor.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
