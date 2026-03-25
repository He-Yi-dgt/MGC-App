import 'package:dio/dio.dart';
import 'package:emart_stucture/core/error/api_error.dart';


class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final message = err.response?.data["message"] ?? "Unknown error";

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: ApiError(message, statusCode: err.response?.statusCode),
      ),
    );
  }
}
