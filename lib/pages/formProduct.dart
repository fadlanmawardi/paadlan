import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smk_product_app/models/product.dart';
import 'package:smk_product_app/providers/product_provider.dart';

class formProductPage extends StatefulWidget {
  String? productId;
  formProductPage({this.productId});

  @override
  State<formProductPage> createState() => _formProductPageState();
}

class _formProductPageState extends State<formProductPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController imageUrlController = TextEditingController();
  TextEditingController ratingController = TextEditingController();

  bool get iseditmode => widget.productId != null;

  initState() {
    super.initState();
    if (iseditmode) {
      final product = context.read<ProductProvider>().getById(widget.productId!);
      if (product != null) {
        nameController.text = product.name;
        priceController.text = product.price.toString();
        descriptionController.text = product.description ?? '';
        categoryController.text = product.category;
        imageUrlController.text = product.imageUrl;
        ratingController.text = product.rating.toString();
      }
    }
  }

  saveproduct() {
    final Provider = context.read<ProductProvider>();

    final newproduct = Product(
      id: iseditmode ? int.parse(widget.productId!) : 0,
      name: nameController.text,
      price: int.parse(priceController.text),
      description: descriptionController.text,
      category: categoryController.text,
      imageUrl: imageUrlController.text,
      rating: double.parse(ratingController.text) ?? 0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now()
    );
    

    if (iseditmode) {
      Provider.updateproduct(newproduct);
    } else {
      Provider.addproduct(newproduct);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Product Page')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Product Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: priceController,
              decoration: InputDecoration(
                labelText: 'Price',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            SizedBox(height: 10),
            TextField(
              controller: categoryController,
              decoration: InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: imageUrlController,
              decoration: InputDecoration(
                labelText: 'Image URL',
                border: OutlineInputBorder(),
              ),
            ),
            Image.network(
              imageUrlController.text,
              width: 100,
              height: 100,
              webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
              errorBuilder: (context, error, stackTrace) {
                return Text('Invalid Image URL');
              },
            ),
            SizedBox(height: 10),
            TextField(
              controller: ratingController,
              decoration: InputDecoration(
                labelText: 'Rating',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => saveproduct(),
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
