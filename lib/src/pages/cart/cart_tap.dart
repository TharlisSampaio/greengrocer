import 'package:flutter/material.dart';
import 'package:greengrocer/src/config/app_data.dart' as AppData;
import 'package:greengrocer/src/config/custom_colors.dart';
import 'package:greengrocer/src/models/cart_item_model.dart';
import 'package:greengrocer/src/pages/cart/components/cart_tile.dart';
import 'package:greengrocer/src/pages/commons_widgets/payment_dialog.dart';
import 'package:greengrocer/src/services/utils_services.dart';

class CartTap extends StatefulWidget {
  CartTap({super.key});

  @override
  State<CartTap> createState() => _CartTapState();
}

class _CartTapState extends State<CartTap> {
  final UtilsServices utilsServices = UtilsServices();

  void removeItemFromCart(CartItemModel cartItem) {
    setState(() {
      AppData.cartItems.remove(cartItem);
    });
  }

  double totalCartPrice() {
    double total = 0;

    for (var item in AppData.cartItems) {
      total += item.getTotalPrice();
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('Carrinho'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: AppData.cartItems.length,
              itemBuilder: (_, index) {
                return CartTile(
                  cartItem: AppData.cartItems[index],
                  remove: removeItemFromCart,);
              },
            ),
          ),
          
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 3,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const Text(
                        'Total geral',
                        style: TextStyle(
                          fontSize: 12,
                        )
                      ),
                      Text(
                        utilsServices.priceToCurrency(totalCartPrice()),
                        style: TextStyle(
                          fontSize: 23,
                          color: CustomColors.customSwatchColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CustomColors.customSwatchColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)
                      ),
                    ),
                    onPressed: () async{
                      bool? result = await showOrderConfirmation();
                      
                      if(result ?? false) {
                        showDialog(
                          context: context, 
                          builder: (_) {
                            return PaymentDialog(
                              order: AppData.orders.first,
                            );
                          }
                        );
                      }
                    },
                    child: const Text(
                      'Concluir pedido',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      )
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> showOrderConfirmation() {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          title: const Text('Confirmação'),
          content: const Text('Deseja realmente concluir o pedido?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text('Não',
                style: TextStyle(
                  color: Colors.green,
                )
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: CustomColors.customSwatchColor,
              ),
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text('Sim', 
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      });
  }
}