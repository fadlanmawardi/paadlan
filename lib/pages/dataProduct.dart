// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:smk_product_app/providers/product_provider.dart';
import 'package:smk_product_app/routes/app_routes.dart';
import 'package:smk_product_app/widgets/price_text.dart';

class Dataproductpage extends StatefulWidget {
  const Dataproductpage({super.key});

  @override
  State<Dataproductpage> createState() => _DataproductpageState();
}

class _DataproductpageState extends State<Dataproductpage> {
  TextEditingController searchcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filtered = context.watch<ProductProvider>().allProducts;
    return Scaffold(
      appBar: AppBar(title: const Text('Data Product Page')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: searchcontroller,
              decoration: InputDecoration(
                labelText: 'search product',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) =>
                  context.read()<ProductProvider>().setquery(value),
            ),
            SizedBox(height: 16),
            filtered.isEmpty
                ? Center(child: Text('no product found'))
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('img')),
                        DataColumn(label: Text('name')),
                        DataColumn(label: Text('harga')),
                        DataColumn(label: Text('rating')),
                        DataColumn(label: Text('kategori')),
                        DataColumn(label: Text('Aksi')),
                      ],
                      rows: filtered.map((product) {
                        return DataRow(
                          key: ValueKey(product.id),
                          cells: [
                            DataCell(
                              Image.network(
                                product.imageUrl,
                                width: 50,
                                height: 50,
                                webHtmlElementStrategy:
                                    WebHtmlElementStrategy.prefer,
                              ),
                            ),
                            DataCell(Text(product.name)),
                            DataCell(PriceText(price: product.price)),
                            DataCell(Text(product.rating.toString())),
                            DataCell(Text(product.category)),
                            DataCell(
                              Row(
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.edit, color: Colors.blue),
                                    onPressed: () => context.goNamed(
                                      AppRoutes.editProduct,
                                      pathParameters: {
                                        'id': product.id.toString(),
                                      },
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text('confirm delete'),
                                        content: Text(
                                          'are you sure to delete ${product.name}?',
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: Text('cancel'),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              context.read<ProductProvider>().deleteProduct(product.id.toString());
                                            },
                                            child: Text('delete'),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(AppRoutes.addProduct);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
