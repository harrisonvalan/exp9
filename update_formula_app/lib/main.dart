import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb ? DefaultFirebaseOptions.web : DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Update App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProductUpdatePage(),
    );
  }
}

class ProductUpdatePage extends StatefulWidget {
  const ProductUpdatePage({super.key});

  @override
  _ProductUpdatePageState createState() => _ProductUpdatePageState();
}

class _ProductUpdatePageState extends State<ProductUpdatePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  String _result = '';
  bool _isLoading = false;
  bool _isUpdateMode = false;

  Future<void> _searchProduct() async {
    setState(() {
      _isLoading = true;
      _result = '';
    });

    String productName = _nameController.text.trim();
    if (productName.isEmpty) {
      setState(() {
        _result = 'Please enter a product name.';
        _isLoading = false;
      });
      return;
    }

    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('products')
          .where('name', isEqualTo: productName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        var doc = querySnapshot.docs.first;
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        int quantity = data['quantity'] ?? 0;
        double price = data['price'] ?? 0.0;

        _quantityController.text = quantity.toString();
        _priceController.text = price.toString();

        String display = 'Name: $productName\nQuantity: $quantity\nPrice: \$${price.toStringAsFixed(2)}';
        if (quantity < 5) {
          display += '\nLow Stock!';
        }

        setState(() {
          _result = display;
          _isUpdateMode = true;
          _isLoading = false;
        });
      } else {
        setState(() {
          _result = 'Product not found';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _result = 'Error: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  Future<void> _updateProduct() async {
    setState(() {
      _isLoading = true;
      _result = '';
    });

    String productName = _nameController.text.trim();
    String quantityText = _quantityController.text.trim();
    String priceText = _priceController.text.trim();

    if (productName.isEmpty) {
      setState(() {
        _result = 'Please enter a product name.';
        _isLoading = false;
      });
      return;
    }

    int? quantity = int.tryParse(quantityText);
    double? price = double.tryParse(priceText);

    if (quantity == null || price == null) {
      setState(() {
        _result = 'Please enter valid quantity and price.';
        _isLoading = false;
      });
      return;
    }

    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('products')
          .where('name', isEqualTo: productName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        var doc = querySnapshot.docs.first;
        await doc.reference.update({
          'name': productName,
          'quantity': quantity,
          'price': price,
          'updatedAt': FieldValue.serverTimestamp(),
        });

        String display = 'Product updated successfully!\n\nName: $productName\nQuantity: $quantity\nPrice: \$${price.toStringAsFixed(2)}';
        if (quantity < 5) {
          display += '\nLow Stock!';
        }

        setState(() {
          _result = display;
          _isLoading = false;
        });
      } else {
        setState(() {
          _result = 'Product not found to update';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _result = 'Error updating product: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Update App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Enter product name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _quantityController,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                border: OutlineInputBorder(),
              ),
              enabled: _isUpdateMode,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Price',
                border: OutlineInputBorder(),
              ),
              enabled: _isUpdateMode,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _searchProduct,
                    child: _isLoading ? const CircularProgressIndicator() : const Text('Search'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (_isLoading || !_isUpdateMode) ? null : _updateProduct,
                    child: _isLoading ? const CircularProgressIndicator() : const Text('Update'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _result,
                  style: TextStyle(
                    color: _result.contains('Error') ? Colors.red : Colors.black,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
