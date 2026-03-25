import 'package:emart_stucture/features/home/models/product_model.dart';
import 'package:emart_stucture/features/home/service/home_service.dart';
import 'package:emart_stucture/features/home/service/home_service_imp.dart';
import 'package:flutter/cupertino.dart';

class ProductProvider extends ChangeNotifier{
  List<ProductModel> pro = [];
  late final HomeService service;
}