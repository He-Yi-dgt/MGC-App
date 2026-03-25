
import '../../../core/network/api_client.dart';
import '../models/product_model.dart';

abstract class HomeService{

  late final ApiClient client;
  HomeService(this.client);

  Future<List<ProductModel>>? getProduct();

}