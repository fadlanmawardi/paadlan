import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:smk_product_app/pages/cart_page..dart';
import 'package:smk_product_app/pages/checkout_page.dart';
import 'package:smk_product_app/pages/dataProduct.dart';
import 'package:smk_product_app/pages/detail_page.dart';
import 'package:smk_product_app/pages/formProduct.dart';
import 'package:smk_product_app/pages/profil_page.dart';
import 'package:smk_product_app/routes/app_routes.dart';
import '../providers/auth_provider.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/home_page.dart';

GoRouter appRouter(AuthProvider auth) {
  return GoRouter(
    initialLocation: AppRoutes.productspath,
    refreshListenable: auth,
    redirect: (context, state) {
      final auth = context.read<AuthProvider>();
      final loggedIn = auth.isAuthenticated;

      final gointologin = state.matchedLocation == AppRoutes.loginpath;
      final gointoregister = state.matchedLocation == AppRoutes.registerpath;

      if (!loggedIn) {
        return gointologin || gointoregister ? null : AppRoutes.loginpath;
      } else {
        if (gointologin || gointoregister) {
          return AppRoutes.productspath;
        }
      }

      return null;
    },
    routes: [
      // Login Route
      GoRoute(
        name: AppRoutes.login,
        path: AppRoutes.loginpath,
        builder: (context, state) => const LoginPage(),
      ),

      // Register Route
      GoRoute(
        name: AppRoutes.register,
        path: AppRoutes.registerpath,
        builder: (context, state) => const RegisterPage(),
      ),

      // Home/Products Routes
      GoRoute(
        name: AppRoutes.productName,
        path: AppRoutes.productspath,
        builder: (context, state) => const HomePage(),
        routes: [
          GoRoute(
            name: AppRoutes.productDetailName,
            path: AppRoutes.productDetailpath, // ':id'
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return DetailPage(productId: id);
            },
          ),
        ],
      ),

      // Profile Route
      GoRoute(
        name: AppRoutes.profileName,
        path: AppRoutes.profilepath,
        builder: (context, state) => const ProfilePage(),
      ),

      // Product Data Management Routes
      GoRoute(
        path: AppRoutes.dataProductpath,
        name: AppRoutes.productData,
        builder: (context, state) => Dataproductpage(),
        routes: [
          GoRoute(
            path: AppRoutes.addProductpath,
            name: AppRoutes.addProduct,
            builder: (context, state) => formProductPage(),
          ),
          GoRoute(
            path: AppRoutes.editProductpath,
            name: AppRoutes.editProduct,
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return formProductPage(productId: id);
            },
          ),
        ],
      ),

      // Cart Route
      GoRoute(
        path: AppRoutes.cartpath,
        name: AppRoutes.cart,
        builder: (context, state) => CartPage(),
      ),

      // Checkout Route
      GoRoute(
        path: AppRoutes.checkoutpath,
        name: AppRoutes.checkout,
        builder: (context, state) => const CheckoutPage(),
      ),
    ],
  );
}
