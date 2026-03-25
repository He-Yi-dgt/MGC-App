import 'package:dio/dio.dart';
import 'package:emart_stucture/core/network/error_interceptor.dart';
import 'package:emart_stucture/core/network/token_interceptor.dart';
import '../config/env.dart';
import '../storage/local_storage.dart';

class ApiClient {
  late Dio dio;

  ApiClient(LocalStorage storage) {
    dio = Dio(BaseOptions(baseUrl: EnvConfig.baseUrl));

    dio.interceptors.addAll([
      TokenInterceptor(storage),
      ErrorInterceptor(),
      LogInterceptor(requestBody: true, responseBody: true),
    ]);
  }
}
