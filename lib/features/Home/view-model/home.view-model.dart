import 'package:flutter/cupertino.dart';
import 'package:joumana/core/api/services/apiservices.dart';

import '../model/productsmodel.dart';

class Productviewmodel extends ChangeNotifier{
  final ApiServices _apiService =ApiServices();
  List<Product> products =[];

  Future<void> fetchproducts()async{
    products=await _apiService.fetchproduct();
    notifyListeners();
  }

}

