

import '../../../core/service/api_service.dart';
import '../models/product_model.dart';
import 'home_service.dart';

class HomeServiceImp extends HomeService{
  late final ApiService? apiService;
  HomeServiceImp(super.client)




  @override
  Future<List<ProductModel>> getProduct() async{
    try{
      final response = await  apiService?.getHome();
      return response;
    }catch(e){
      print('Error');
    }
  }}