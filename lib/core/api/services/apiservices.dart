import 'dart:convert';

import 'package:joumana/core/api/constants/apiconstants.dart';
import 'package:http/http.dart' as http;
import '../../../features/Home/model/productsmodel.dart';

class ApiServices{
  Future <List<Product>>fetchproduct()async{
    final response=await http.get(Uri.parse(ApiConstants.Baseurl +ApiConstants.Products));
    if(response.statusCode==200){
      final data = json.decode(response.body);
      final List Productsjson = data['products'];
      return Productsjson.map((json)=>Product.FromJson(json)).toList();
    }
    else {
      throw Exception('failed to Load Products');
    }

  }

}