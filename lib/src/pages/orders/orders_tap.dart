import 'package:flutter/material.dart';
import 'package:greengrocer/src/config/app_data.dart' as appData;
import 'package:greengrocer/src/pages/orders/components/order_tile.dart';

class OrdersTap extends StatelessWidget {
  const OrdersTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos'),
        backgroundColor: Colors.green,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        physics: BouncingScrollPhysics(),
        itemBuilder: (_,index) => OrderTile(order: appData.orders[index]),
        separatorBuilder: (_, index) {
          return SizedBox(
            height: 10,
          );
        },
        itemCount: appData.orders.length,
      ),
    );
  }
}
