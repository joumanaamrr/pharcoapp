
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view-model/home.view-model.dart';

class homescreen extends StatelessWidget {
  static const String routName='homescreen';
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => Productviewmodel()..fetchproducts(),
      child: Scaffold(
        appBar: AppBar(title: Text('Products')),
        body: Consumer<Productviewmodel>(
          builder: (context, vm, child) {
            return ListView.builder(
              itemCount: vm.products.length,
              itemBuilder: (context, index) {
                final product = vm.products[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading:Image.network(
                      product.thumbnail.isNotEmpty ? product.thumbnail : 'https://via.placeholder.com/50',
                      width: 100,
                      height:100,
                      fit: BoxFit.cover,
                    ),
                    title: Text(product.title,style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold
                    ),),
                    subtitle: Text(product.description, style:TextStyle(
                        fontSize: 20,
                        ),),
                    trailing: Text('\$${product.price.toStringAsFixed(2)}',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold),
                  ),
                  ),);
              },
            );
          },
        ),
      ),
    );
  }
}