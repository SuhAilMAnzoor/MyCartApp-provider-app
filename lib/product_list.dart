import 'package:cart_provider/cart_screen.dart';
import 'package:cart_provider/model/cart_model.dart';
import 'package:cart_provider/product_provider.dart';
import 'package:cart_provider/services/db_helper.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:badges/badges.dart';
import 'package:provider/provider.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

DBHelper? dbHelper = DBHelper();
List<String> productName = [
  'Mango',
  "Orange",
  'Grapes',
  'Banana',
  'Chery',
  'Peach',
  'Mixed Fruit Basket',
];
List<String> productUnit = ['KG', 'Dozen', 'KG', 'Dozen', 'KG', 'KG', 'KG'];
List<int> productPrice = [10, 20, 30, 40, 50, 60, 70];
List<String> productImage = [
  'https://image.shutterstock.com/image-photo/mango-isolated-on-white-background-600w-610892249.jpg',
  'https://www.shutterstock.com/image-photo/orange-fruit-slices-leaves-isolated-600w-1386912362.jpg',
  'https://image.shutterstock.com/image-photo/green-grape-leaves-isolated-on-600w-533487490.jpg',
  'https://www.shutterstock.com/image-photo/bunch-bananas-isolated-on-white-600w-1722111529.jpg',
  'https://www.shutterstock.com/image-photo/cherry-three-berries-isolated-on-600w-249905896.jpg',
  'https://www.shutterstock.com/image-photo/bunch-whole-cut-nectarines-on-600w-2522891617.jpg',
  'https://www.shutterstock.com/image-photo/assorted-fresh-fruits-berries-flat-600w-2673510995.jpg',
];

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Product List"),
        centerTitle: true,
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            child: Center(
              child: Badge(
                badgeContent: Consumer<ProductProvider>(
                  builder: (context, value, child) {
                    return Text(
                      value.counter.toString(),
                      style: TextStyle(color: Colors.white),
                    );
                  },
                ),
                child: Icon(Icons.shopping_bag_outlined),
              ),
            ),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: productName.length,
              itemBuilder: (context, index) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Image(
                              height: 100,
                              width: 100,
                              image: NetworkImage(
                                productImage[index].toString(),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    productName[index],
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    productUnit[index].toString() +
                                        " " +
                                        r"$" +
                                        productPrice[index].toString(),
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: InkWell(
                                      onTap: () {
                                        dbHelper!
                                            .insert(
                                              Cart(
                                                id: index,
                                                productID: index.toString(),
                                                productName: productName[index]
                                                    .toString(),
                                                initialPrice:
                                                    productPrice[index],
                                                productPrice:
                                                    productPrice[index],
                                                quantity: 1,
                                                unitTag: productUnit[index]
                                                    .toString(),
                                                image: productImage[index]
                                                    .toString(),
                                              ),
                                            )
                                            .then((value) {
                                              print("Product is added to cart");
                                              productProvider.addTotalPrice(
                                                double.parse(
                                                  productPrice[index]
                                                      .toString(),
                                                ),
                                              );
                                              productProvider.addCounter();
                                            })
                                            .onError((error, stackTrace) {
                                              print(error.toString());
                                            });
                                      },
                                      child: Container(
                                        height: 35,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          color: Colors.green,
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Add to cart",
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
