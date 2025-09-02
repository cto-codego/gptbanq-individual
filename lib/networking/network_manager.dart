import 'dart:convert';

import 'package:gptbanq/Models/application.dart';
import 'package:gptbanq/Screens/Splash_screen/Welcom_screen.dart';
import 'package:gptbanq/Screens/no_network_connection/no_network_connection.dart';
import 'package:gptbanq/utils/connectionStatusSingleton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'app_config.dart';

enum HttpMethod { Get, Post, Put, Patch, Delete }

class NetworkManager {
  static final NetworkManager _singleton = NetworkManager._internal();

  factory NetworkManager() {
    return _singleton;
  }

  NetworkManager._internal();

  Dio dio = Dio();

  static bool _navigatingToLogin = false;
  bool _interceptorAdded = false;

  void setDioOptions() {
    dio.options.contentType = Headers.jsonContentType;
    dio.options.headers = {
      'User-Agent': AppConfig.userAgent,
    };

    if (!_interceptorAdded) {
      dio.interceptors.add(
        InterceptorsWrapper(
          onResponse: (response, handler) {
            if (_isUnauthorizedPayload(response.data) ||
                response.statusCode == 401) {
              _redirectToLogin();
              handler.reject(
                DioException(
                  requestOptions: response.requestOptions,
                  response: response,
                  type: DioExceptionType.badResponse,
                  error: 'Unauthorized',
                ),
              );
              return;
            }
            handler.next(response);
          },
        ),
      );
      _interceptorAdded = true;
    }
  }

  Future<Response?> callApi({
    required HttpMethod method,
    required String urlEndPoint,
    Map<String, dynamic>? queryParameters,
    Options? options,
    Map<String, dynamic>? body,
    FormData? formData,
    bool isMedia = false,
    String? customUserAgent,
  }) async {
    setDioOptions();

    if (customUserAgent != null) {
      dio.options.headers['User-Agent'] = customUserAgent;
    }

    var requestURL = AppConfig.baseUrl + urlEndPoint;
    debugPrint("Request URL: $requestURL");

    if (await ConnectionStatusSingleton.getInstance().isConnectedToInternet()) {
      try {
        switch (method) {
          case HttpMethod.Get:
            return await dio.get(
              requestURL,
              queryParameters: queryParameters,
              options: options,
            );
          case HttpMethod.Post:
            return await dio.post(
              requestURL,
              queryParameters: queryParameters,
              options: options,
              data: isMedia ? formData : body,
            );
          case HttpMethod.Put:
            return await dio.put(
              requestURL,
              queryParameters: queryParameters,
              options: options,
              data: formData,
            );
          case HttpMethod.Patch:
            return await dio.patch(
              requestURL,
              queryParameters: queryParameters,
              options: options,
              data: formData,
            );
          case HttpMethod.Delete:
            return await dio.delete(
              requestURL,
              options: options,
            );
        }
      } on DioException catch (error) {
        final resp = error.response;
        final data =
            resp?.data ?? {'message': error.message ?? 'Request error'};
        return Response(
          data: data,
          statusCode: resp?.statusCode ?? 0,
          requestOptions:
              resp?.requestOptions ?? RequestOptions(path: requestURL),
        );
      }
    } else {
      debugPrint("No internet connection.");
      Application.navKey.currentState!.push(
        MaterialPageRoute(builder: (context) => NoNetworkConnectionScreen()),
      );
      return Response(
        requestOptions: RequestOptions(path: requestURL),
      );
    }
    return null;
  }

  bool _isUnauthorizedPayload(dynamic data) {
    // If backend returns a JSON string, parse it first
    if (data is String) {
      try {
        data = jsonDecode(data);
      } catch (_) {
        return false;
      }
    }

    if (data is Map) {
      final status = data['status'];
      final msg = (data['text'] ?? data['message'])?.toString().toLowerCase();

      if (status == 0 && msg != null) {
        // tolerate spelling/case variations
        return msg.contains('unauthorized access') ||
            msg.contains('unaurhorized access'); // observed typo
      }
    }
    return false;
  }

  void _redirectToLogin() {
    if (_navigatingToLogin) return;
    _navigatingToLogin = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final nav = Application.navKey.currentState;
      if (nav == null) {
        _navigatingToLogin = false;
        return;
      }
      nav.pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => WelcomeScreen()),
        (route) => false,
      );
      _navigatingToLogin = false;
    });
  }
}
