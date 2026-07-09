import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/product.dart';
import '../screens/splash_screen.dart';
import '../screens/sign_in_screen.dart';
import '../screens/sign_up_screen.dart';
import '../screens/sign_up_success_screen.dart';
import '../screens/facebook_login_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/instructions_sent_screen.dart';
import '../screens/mock_email_screen.dart';
import '../screens/new_password_screen.dart';
import '../screens/reset_success_screen.dart';
import '../screens/product_list_screen.dart';
import '../screens/product_detail_screen.dart';
import '../screens/reviews_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/shipping_address_screen.dart';
import '../screens/payment_method_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/congratulations_screen.dart';

/// Loyihadagi barcha marshrut (path) va nomlar (name) shu sinfda e'lon
/// qilinadi. Bu navigatsiyani tizimli boshqarishga yordam beradi.
///
/// Diqqat: birinchi (ildiz) sahifalarning path'i "/" bilan boshlanadi,
/// ichki (nested) sahifalarnikida esa "/" ishlatilmaydi.
abstract final class AppRoutes {
  // Ilova ochilganda ko'rsatiladigan dastlabki joylashuv.
  static const String initialLocation = splash;

  // --- Paths ---
  static const String splash = '/';
  static const String signIn = '/signin';
  static const String signUp = '/signup';
  static const String signUpSuccess = '/signup-success';
  static const String facebookLogin = '/facebook-login';
  static const String forgotPassword = '/forgot-password';
  static const String instructionsSent = '/instructions-sent';
  static const String mockEmail = '/mock-email';
  static const String newPassword = '/new-password';
  static const String resetSuccess = '/reset-success';

  static const String products = '/products';
  // Ichki (nested) sahifalar uchun to'liq path'lar:
  static const String productDetail = '/products/detail';
  static const String reviews = '/products/detail/reviews';

  static const String cart = '/cart';
  static const String shipping = '/cart/shipping';
  static const String payment = '/cart/shipping/payment';
  static const String checkout = '/cart/shipping/payment/checkout';

  static const String congratulations = '/congratulations';

  // --- Names (unique bo'lishi shart) ---
  static const String splashName = 'splash';
  static const String signInName = 'signin';
  static const String signUpName = 'signup';
  static const String signUpSuccessName = 'signupSuccess';
  static const String facebookLoginName = 'facebookLogin';
  static const String forgotPasswordName = 'forgotPassword';
  static const String instructionsSentName = 'instructionsSent';
  static const String mockEmailName = 'mockEmail';
  static const String newPasswordName = 'newPassword';
  static const String resetSuccessName = 'resetSuccess';
  static const String productsName = 'products';
  static const String productDetailName = 'productDetail';
  static const String reviewsName = 'reviews';
  static const String cartName = 'cart';
  static const String shippingName = 'shipping';
  static const String paymentName = 'payment';
  static const String checkoutName = 'checkout';
  static const String congratulationsName = 'congratulations';
}


final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.initialLocation,
  debugLogDiagnostics: true,
  routes: [
    // --- Splash & Auth flow ---
    GoRoute(
      name: AppRoutes.splashName,
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      name: AppRoutes.signInName,
      path: AppRoutes.signIn,
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      name: AppRoutes.signUpName,
      path: AppRoutes.signUp,
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      name: AppRoutes.signUpSuccessName,
      path: AppRoutes.signUpSuccess,
      builder: (context, state) => const SignUpSuccessScreen(),
    ),
    GoRoute(
      name: AppRoutes.facebookLoginName,
      path: AppRoutes.facebookLogin,
      builder: (context, state) => const FacebookLoginScreen(),
    ),

    // --- Parolni tiklash flow ---
    GoRoute(
      name: AppRoutes.forgotPasswordName,
      path: AppRoutes.forgotPassword,
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      name: AppRoutes.instructionsSentName,
      path: AppRoutes.instructionsSent,
      builder: (context, state) {
        // email queryParameters orqali uzatiladi.
        final email = state.uri.queryParameters['email'] ?? '';
        return InstructionsSentScreen(email: email);
      },
    ),
    GoRoute(
      name: AppRoutes.mockEmailName,
      path: AppRoutes.mockEmail,
      builder: (context, state) {
        final email = state.uri.queryParameters['email'] ?? '';
        return MockEmailScreen(email: email);
      },
    ),
    GoRoute(
      name: AppRoutes.newPasswordName,
      path: AppRoutes.newPassword,
      builder: (context, state) => const NewPasswordScreen(),
    ),
    GoRoute(
      name: AppRoutes.resetSuccessName,
      path: AppRoutes.resetSuccess,
      builder: (context, state) => const ResetSuccessScreen(),
    ),

    // --- Products (nested navigation) ---
    GoRoute(
      name: AppRoutes.productsName,
      path: AppRoutes.products,
      builder: (context, state) => const ProductListScreen(),
      routes: [
        GoRoute(
          name: AppRoutes.productDetailName,
          path: 'detail',
          builder: (context, state) {
            // Product model obyekti extra orqali uzatiladi.
            final product = state.extra as Product;
            return ProductDetailScreen(product: product);
          },
          routes: [
            GoRoute(
              name: AppRoutes.reviewsName,
              path: 'reviews',
              builder: (context, state) {
                final reviewCount =
                    int.tryParse(state.uri.queryParameters['count'] ?? '') ?? 0;
                return ReviewsScreen(reviewCount: reviewCount);
              },
            ),
          ],
        ),
      ],
    ),

    // --- Cart & Checkout flow (nested navigation) ---
    GoRoute(
      name: AppRoutes.cartName,
      path: AppRoutes.cart,
      builder: (context, state) => const CartScreen(),
      routes: [
        GoRoute(
          name: AppRoutes.shippingName,
          path: 'shipping',
          builder: (context, state) => const ShippingAddressScreen(),
          routes: [
            GoRoute(
              name: AppRoutes.paymentName,
              path: 'payment',
              builder: (context, state) => const PaymentMethodScreen(),
              routes: [
                GoRoute(
                  name: AppRoutes.checkoutName,
                  path: 'checkout',
                  builder: (context, state) => const CheckoutSummaryScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    GoRoute(
      name: AppRoutes.congratulationsName,
      path: AppRoutes.congratulations,
      builder: (context, state) => const CongratulationsScreen(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Sahifa topilmadi: ${state.uri}'),
    ),
  ),
);
