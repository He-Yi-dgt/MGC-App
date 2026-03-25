import 'package:dio/dio.dart';
import 'package:emart_stucture/core/network/api_endpoin.dart';
import '../storage/local_storage.dart';

class RefreshTokenInterceptor extends Interceptor {
  final Dio dio;
  final LocalStorage storage;

  RefreshTokenInterceptor(this.dio, this.storage,);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final refreshToken = await storage.getRefreshToken('');

      try {
        final response = await dio.post(ApiEndpoints.refresh, data: {
          "refreshToken": refreshToken
        });

        final newToken = response.data['accessToken'];
        await storage.saveToken(newToken);

        final options = err.requestOptions;
        options.headers["Authorization"] = "Bearer $newToken";

        final cloneReq = await dio.fetch(options);
        return handler.resolve(cloneReq);

      } catch (e) {
        return handler.next(err);
      }
    }

    return handler.next(err);
  }
}
