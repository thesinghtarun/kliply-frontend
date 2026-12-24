import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kliply/const/string_const.dart';
import 'package:kliply/routes/api_routes.dart';
import 'package:kliply/services/api/dio_client.dart';
import 'package:kliply/services/device_info_service.dart';
import 'package:kliply/ui/widgets/app_snackbar.dart';

class FeedbackController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RxnString selectedOption = RxnString();
  final RxBool isSubmitting = false.obs;

  final TextEditingController otherController = TextEditingController();
  final TextEditingController suggestionsController = TextEditingController();
  final TextEditingController contactController = TextEditingController();

  final List<String> feedbackOptions = const [
    StringConst.feedbackOptionBug,
    StringConst.feedbackOptionFeature,
    StringConst.feedbackOptionQuality,
    StringConst.feedbackOptionCaptions,
    StringConst.feedbackOptionPerformance,
    StringConst.feedbackOptionOther,
  ];

  bool get isOtherSelected =>
      selectedOption.value == StringConst.feedbackOptionOther;

  void selectOption(String option) {
    selectedOption.value = option;
  }

  String? validateOtherField(String? value) {
    if (isOtherSelected && (value == null || value.trim().isEmpty)) {
      return StringConst.feedbackOtherValidationError;
    }
    return null;
  }

  Future<void> submitFeedback() async {
    if (isSubmitting.value) return;

    if (selectedOption.value == null) {
      AppSnackbar.error(
        title: StringConst.feedbackNoOptionTitle,
        message: StringConst.feedbackNoOptionMessage,
      );
      return;
    }

    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();
    isSubmitting.value = true;

    try {
      final deviceId = Get.isRegistered<DeviceInfoService>()
          ? await DeviceInfoService.to.getDeviceId()
          : 'unknown';

      final feedbackText = isOtherSelected
          ? otherController.text.trim()
          : selectedOption.value!;

      final payload = {
        'deviceId': deviceId,
        'feedback': feedbackText,
        'suggestions': suggestionsController.text.trim(),
        'contact': contactController.text.trim(),
      };

      await DioClient.to.post(
        ApiRoutes.feedback,
        data: payload,
      );

      Get.back();
      AppSnackbar.success(
        title: StringConst.feedbackSuccessTitle,
        message: StringConst.feedbackSuccessMessage,
      );
    } on DioException catch (e) {
      final serverMessage = e.response?.data is Map
          ? e.response?.data['message']?.toString()
          : null;
      AppSnackbar.error(
        title: StringConst.feedbackErrorTitle,
        message: (serverMessage != null && serverMessage.isNotEmpty)
            ? serverMessage
            : StringConst.feedbackErrorMessage,
      );
    } catch (_) {
      AppSnackbar.error(
        title: StringConst.feedbackErrorTitle,
        message: StringConst.feedbackErrorMessage,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    otherController.dispose();
    suggestionsController.dispose();
    contactController.dispose();
    super.onClose();
  }
}
