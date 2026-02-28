import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:smk_product_app/providers/cart_provider.dart';
import 'package:smk_product_app/providers/product_provider.dart';
import 'package:smk_product_app/providers/auth_provider.dart';

import '../widgets/product_card.dart';
import '../routes/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchC = TextEditingController();

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ProductProvider>().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final products = context.watch<ProductProvider>().allProducts;
    final auth = context.watch<AuthProvider>(); 

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 160,
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            title: const Text("SMK Product App"),

            /// ===== ACTIONS =====
            actions: [
              /// CART
              IconButton(
                onPressed: () {
                  context.pushNamed(AppRoutes.cart);
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(Icons.shopping_cart),
                    Positioned(
                      right: -6,
                      top: -6,
                      child: Consumer<CartProvider>(
                        builder: (_, cart, __) {
                          if (cart.totalqty == 0) return const SizedBox();
                          return Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              cart.totalqty.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              /// PROFILE
              IconButton(
                icon: const Icon(Icons.person),
                tooltip: "Profil",
                onPressed: () {
                  context.goNamed(AppRoutes.profileName);
                },
              ),

              /// LOGOUT
              IconButton(
                icon: const Icon(Icons.logout),
                tooltip: "Logout",
                onPressed: () {
                  auth.logout();
                },
              ),
            ],

            // flexibleSpace: FlexibleSpaceBar(
            //   background: Container(
            //     decoration: BoxDecoration(
            //       gradient: LinearGradient(
            //         colors: [
            //           theme.colorScheme.primary,
            //           theme.colorScheme.tertiary,
            //         ],
            //       ),
            //     ),
            //     alignment: Alignment.bottomLeft,
            //     padding: const EdgeInsets.all(16),

            //     /// INFO USER (OPSIONAL)
            //     child: Text(
            //       auth. != null
            //           ? "Login sebagai: ${auth.currentUser}"
            //           : "",
            //       style: TextStyle(
            //         color: theme.colorScheme.onPrimary.withOpacity(0.9),
            //       ),
            //     ),
            //   ),
            // ),
          ),

          /// SEARCH
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchC,
                onChanged: (v) {
                  context.read<ProductProvider>().setQuery('');
                },
                decoration: InputDecoration(
                  hintText: "Cari produk",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),

          /// GRID PRODUK
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = products[index];
                  return ProductCard(
                    product: item,
                    onTap: () {
                      context.goNamed(
                        AppRoutes.productDetailName,
                        pathParameters: {'id': item.id.toString()},
                      );
                    },
                  );
                },
                childCount: products.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.74,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
