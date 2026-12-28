import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

class DioClient {
  // Singleton setup
  DioClient._internal() {
    if(Platform.isAndroid || Platform.isIOS) {
      // final String homeIp='192.168.1.5';
      _dio = Dio(
        BaseOptions(
          // baseUrl: 'https://${homeIp}:7125/',
          baseUrl: 'https://10.0.2.2:7125/',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {'content-type': 'application/json; charset=utf-8'},
        ),
      );
      _dio.httpClientAdapter=IOHttpClientAdapter(
          createHttpClient: () {
            final client = HttpClient();
            client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
            return client;
          },
      );
    }else if(Platform.isWindows){
      _dio = Dio(
        BaseOptions(
          baseUrl: 'https://localhost:7125',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(minutes: 2),
          headers: {'content-type': 'application/json; charset=utf-8'},
        ),
      );
      _dio.httpClientAdapter=IOHttpClientAdapter(
        createHttpClient: () {
          final client = HttpClient();
          client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
          return client;
        },
      );
    }
    // Add shared interceptors here (auth tokens, logging, error handling)
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Example: options.headers['Authorization'] = 'Bearer $token';
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          // Global error handling
          return handler.next(e);
        },
      ),
    );
  }

  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  late final Dio _dio;
  Dio get dio => _dio;
}
