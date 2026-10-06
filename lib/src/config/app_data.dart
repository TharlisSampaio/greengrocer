
import 'package:greengrocer/src/models/cart_item_model.dart';
import 'package:greengrocer/src/models/item_model.dart';
import 'package:greengrocer/src/models/order_model.dart';
import 'package:greengrocer/src/models/user_model.dart';

ItemModel apple = ItemModel(
  description:
      'A melhor maçã da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.',
  imgUrl: 'assets/fruits/apple.png',
  itemName: 'Maçã',
  price: 5.5,
  unit: 'kg',
);

ItemModel grape = ItemModel(
  imgUrl: 'assets/fruits/grape.png',
  itemName: 'Uva',
  price: 7.4,
  unit: 'kg',
  description:
      'A melhor uva da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.',
);

ItemModel guava = ItemModel(
  imgUrl: 'assets/fruits/guava.png',
  itemName: 'Goiaba',
  price: 11.5,
  unit: 'kg',
  description:
      'A melhor goiaba da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.',
);

ItemModel kiwi = ItemModel(
  imgUrl: 'assets/fruits/kiwi.png',
  itemName: 'Kiwi',
  price: 2.5,
  unit: 'un',
  description:
      'O melhor kiwi da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.',
);

ItemModel mango = ItemModel(
  imgUrl: 'assets/fruits/mango.png',
  itemName: 'Manga',
  price: 2.5,
  unit: 'un',
  description:
      'A melhor manga da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.',
);

ItemModel papaya = ItemModel(
  imgUrl: 'assets/fruits/papaya.png',
  itemName: 'Mamão papaya',
  price: 8,
  unit: 'kg',
  description:
      'O melhor mamão da região e que conta com o melhor preço de qualquer quitanda. Este item conta com vitaminas essenciais para o fortalecimento corporal, resultando em uma vida saudável.',
);

// Lista de produtos
List<ItemModel> items = [
  apple,
  grape,
  guava,
  kiwi,
  mango,
  papaya,
];

List<String> categories = [
  'Frutas',
  'Grãos',
  'Verduras',
  'Temperos',
  'Cereais',
];

List<CartItemModel> cartItems = [
  CartItemModel(item: apple, quantity: 2),
  CartItemModel(item: grape, quantity: 1),
  CartItemModel(item: guava, quantity: 3),
];

UserModel user = UserModel(
  name: 'Tharlis Sampaio',
  email: 'tharlis.sampaio@example.com',
  phone: '(11) 99999-9999',
  cpf: '123.456.789-00',
  password: 'password123',
);


List<OrderModel> orders = [
  OrderModel(
    id: '1',
    createdDateTime: DateTime.parse('2023-06-01 10:00:00'),
    overdueDateTime: DateTime.parse('2023-06-05 10:00:00'),
    items: [
      CartItemModel(item: apple, quantity: 2),
      CartItemModel(item: grape, quantity: 1),
    ],
    status: 'delivered',
    copyAndPaste: '1234567890',
    total: 16.4,
  ),
  OrderModel(
    id: '2',
    createdDateTime: DateTime.parse('2023-06-02 14:30:00'),
    overdueDateTime: DateTime.parse('2023-06-06 14:30:00'),
    items: [
      CartItemModel(item: guava, quantity: 3),
      CartItemModel(item: kiwi, quantity: 2),
    ],
    status: 'pending_payment',
    copyAndPaste: '0987654321',
    total: 29.5,
  ),
  OrderModel(
    id: '3',
    createdDateTime: DateTime.parse('2023-06-03 09:15:00'),
    overdueDateTime: DateTime.parse('2023-06-07 09:15:00'),
    items: [
      CartItemModel(item: mango, quantity: 1),
      CartItemModel(item: papaya, quantity: 2),
    ],
    status: 'canceled',
    copyAndPaste: '5678901234',
    total: 18.0,
  ),
];