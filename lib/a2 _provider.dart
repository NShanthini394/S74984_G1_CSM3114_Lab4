import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartModel extends ChangeNotifier {
  int count = 0;
  void addItem() {
    count = count + 1;
    notifyListeners();
  }

  void removeItem() {
    if (count > 0) {
      count = count - 1;
      notifyListeners();
    }
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ShopPage(),
      ),
    ),
  );
}

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kedai UMT'),
        actions: const [CartBadge()],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                context.read<CartModel>().addItem();
              },
              child: const Text('Add to Cart'),
            ),
            OutlinedButton(
              onPressed: () {
                context.read<CartModel>().removeItem();
              },
              child: const Text('Remove'),
            ),
          ],
        ),
      ),
    );
  }
}

class CartBadge extends StatelessWidget {
  const CartBadge({super.key});
  @override
  Widget build(BuildContext context) {
    int count = context.watch<CartModel>().count;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Cart: $count', style: const TextStyle(fontSize: 18)),
    );
  }
}
