import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiLoggerInterceptor extends Interceptor {
  static const String _line =
      '════════════════════════════════════════════════════════════════';
  static const JsonEncoder _prettyJson = JsonEncoder.withIndent('  ');

  String _formatData(dynamic data) {
    if (data == null) return 'null';
    if (data is Map || data is List) {
      try {
        return _prettyJson.convert(data);
      } catch (_) {
        return data.toString();
      }
    }
    return data.toString();
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(_line);
      debugPrint('API REQUEST: ${options.method}');
      debugPrint('Base URL : ${options.baseUrl}');
      debugPrint('Endpoint : ${options.path}');
      if (options.queryParameters.isNotEmpty) {
        debugPrint('Query    : ${_formatData(options.queryParameters)}');
      }
      debugPrint('Headers  : ${_formatData(options.headers)}');
      if (options.data != null) {
        debugPrint('Body     :\n${_formatData(options.data)}');
      }
      debugPrint(_line);
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(_line);
      debugPrint('API RESPONSE: ${response.statusCode}');
      debugPrint('Base URL : ${response.requestOptions.baseUrl}');
      debugPrint('Endpoint : ${response.requestOptions.path}');
      debugPrint('Response :\n${_formatData(response.data)}');
      debugPrint(_line);
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(_line);
      debugPrint('API ERROR: ${err.response?.statusCode ?? err.type.name}');
      debugPrint('Base URL : ${err.requestOptions.baseUrl}');
      debugPrint('Endpoint : ${err.requestOptions.path}');
      debugPrint('Message  : ${err.message}');
      if (err.response?.data != null) {
        debugPrint('Response :\n${_formatData(err.response?.data)}');
      }
      debugPrint(_line);
    }
    handler.next(err);
  }
}
