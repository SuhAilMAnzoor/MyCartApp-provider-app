import 'package:cart_provider/model/cart_model.dart';
import 'package:cart_provider/product_provider.dart';
import 'package:cart_provider/services/db_helper.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:provider/provider.dart';
import 'package:badges/badges.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  DBHelper? dbHelper = DBHelper();
  @override
  Widget build(BuildContext context) {
    final providerProvider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("My Products"),
        centerTitle: true,
        actions: [
          Badge(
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
          SizedBox(width: 20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FutureBuilder(
              future: providerProvider.getData(),
              builder: (context, AsyncSnapshot<List<Cart>> snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Column(
                    children: [
                      Image(image: AssetImage('assets/images/empty.png')),
                      SizedBox(height: 5),
                      Center(child: Text("Please buy products, cart is empty")),
                    ],
                  );
                }
                return Expanded(
                  child: ListView.builder(
                    itemCount: snapshot.data!.length,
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
                                      snapshot.data![index].image.toString(),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              snapshot.data![index].productName
                                                  .toString(),
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                dbHelper!.delete(
                                                  snapshot.data![index].id!,
                                                );
                                                providerProvider
                                                    .removeCounter();
                                                providerProvider
                                                    .removeTotalPrice(
                                                      double.parse(
                                                        snapshot
                                                            .data![index]
                                                            .productPrice
                                                            .toString(),
                                                      ),
                                                    );
                                              },
                                              child: Icon(Icons.delete),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          snapshot.data![index].unitTag
                                                  .toString() +
                                              " " +
                                              r"$" +
                                              snapshot.data![index].productPrice
                                                  .toString(),
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: InkWell(
                                            onTap: () {},
                                            child: Container(
                                              height: 35,
                                              width: 100,
                                              decoration: BoxDecoration(
                                                color: Colors.green,
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  4.0,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        int quantity = snapshot
                                                            .data![index]
                                                            .quantity!;
                                                        int price = snapshot
                                                            .data![index]
                                                            .initialPrice!;
                                                        quantity--;
                                                        int? newPrice =
                                                            price * quantity;

                                                        if (quantity > 0) {
                                                          dbHelper!
                                                              .updateQuantity(
                                                                Cart(
                                                                  id: snapshot
                                                                      .data![index]
                                                                      .id!,
                                                                  productID: snapshot
                                                                      .data![index]
                                                                      .id!
                                                                      .toString(),
                                                                  productName: snapshot
                                                                      .data![index]
                                                                      .productName!,
                                                                  initialPrice: snapshot
                                                                      .data![index]
                                                                      .initialPrice!,
                                                                  productPrice:
                                                                      newPrice,
                                                                  quantity:
                                                                      quantity,
                                                                  unitTag: snapshot
                                                                      .data![index]
                                                                      .unitTag
                                                                      .toString(),
                                                                  image: snapshot
                                                                      .data![index]
                                                                      .image
                                                                      .toString(),
                                                                ),
                                                              )
                                                              .then((value) {
                                                                newPrice = 0;
                                                                quantity = 0;
                                                                providerProvider.removeTotalPrice(
                                                                  double.parse(
                                                                    snapshot
                                                                        .data![index]
                                                                        .initialPrice!
                                                                        .toString(),
                                                                  ),
                                                                );
                                                              })
                                                              .onError((
                                                                error,
                                                                stackTrace,
                                                              ) {
                                                                print(
                                                                  error
                                                                      .toString(),
                                                                );
                                                              });
                                                        }
                                                      },
                                                      child: Icon(
                                                        Icons.remove,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    Text(
                                                      snapshot
                                                          .data![index]
                                                          .quantity
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontSize: 18,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        int quantity = snapshot
                                                            .data![index]
                                                            .quantity!;
                                                        int price = snapshot
                                                            .data![index]
                                                            .initialPrice!;
                                                        quantity++;
                                                        int? newPrice =
                                                            price * quantity;
                                                        dbHelper!
                                                            .updateQuantity(
                                                              Cart(
                                                                id: snapshot
                                                                    .data![index]
                                                                    .id!,
                                                                productID: snapshot
                                                                    .data![index]
                                                                    .id!
                                                                    .toString(),
                                                                productName: snapshot
                                                                    .data![index]
                                                                    .productName!,
                                                                initialPrice: snapshot
                                                                    .data![index]
                                                                    .initialPrice!,
                                                                productPrice:
                                                                    newPrice,
                                                                quantity:
                                                                    quantity,
                                                                unitTag: snapshot
                                                                    .data![index]
                                                                    .unitTag
                                                                    .toString(),
                                                                image: snapshot
                                                                    .data![index]
                                                                    .image
                                                                    .toString(),
                                                              ),
                                                            )
                                                            .then((value) {
                                                              newPrice = 0;
                                                              quantity = 0;
                                                              providerProvider.addTotalPrice(
                                                                double.parse(
                                                                  snapshot
                                                                      .data![index]
                                                                      .initialPrice!
                                                                      .toString(),
                                                                ),
                                                              );
                                                            })
                                                            .onError((
                                                              error,
                                                              stackTrace,
                                                            ) {
                                                              print(
                                                                error
                                                                    .toString(),
                                                              );
                                                            });
                                                      },
                                                      child: Icon(
                                                        Icons.add,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ],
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
                );
              },
            ),
            Consumer<ProductProvider>(
              builder: (context, value, child) {
                return Visibility(
                  visible: value.getTotalPrice().toStringAsFixed(2) == "0.00"
                      ? false
                      : true,
                  child: Column(
                    children: [
                      ReusableWidget(
                        title: 'Sub Total',
                        value: r'$' + value.getTotalPrice().toStringAsFixed(2),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ReusableWidget extends StatelessWidget {
  final String title, value;
  const ReusableWidget({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          Text(value.toString(), style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}
