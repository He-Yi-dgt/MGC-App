import 'package:emart_stucture/core/network/api_endpoin.dart';
import 'package:emart_stucture/features/home/models/product_model.dart';
import 'package:retrofit/http.dart';
@RestApi() 
abstract class ApiService {

  @POST(ApiEndpoints.login)
  Future<dynamic> login(@Body() Map<String, dynamic> body);

  @POST(ApiEndpoints.register)
  // Note: Using dynamic works, but it's better to use a Model (e.g., RegisterResponse)
  Future<dynamic> register(@Body() Map<String, dynamic> body);

  @GET(ApiEndpoints.profile)
  Future<dynamic> getProfile();

  @GET(ApiEndpoints.home)
  Future<List<ProductModel>>? getHome();
}