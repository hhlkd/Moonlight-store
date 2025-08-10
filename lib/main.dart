import 'package:flutter/material.dart';
import 'package:moonlight_store/provider/CartProvider.dart';
import 'package:moonlight_store/provider/FavoritesProvider.dart';
import 'package:moonlight_store/screens/Address/Add_Address_screen.dart';
import 'package:moonlight_store/screens/Address/Manage_Address.dart';
import 'package:moonlight_store/screens/Cart_screen/cart_screen.dart';
import 'package:moonlight_store/screens/Category/AllCategory.dart';
import 'package:moonlight_store/screens/Chat_Screen/Chat_screen.dart';
import 'package:moonlight_store/screens/Login_sreen/login_screen.dart';
import 'package:moonlight_store/screens/MyOrders_Screen/Coupon_screen.dart';
import 'package:moonlight_store/screens/MyOrders_Screen/MyOrders_Screen.dart';
import 'package:moonlight_store/screens/Payments/E_Reciep.dart';
import 'package:moonlight_store/screens/Payments/Mywallet_screen.dart';
import 'package:moonlight_store/screens/Payments/Payment_methods.dart';
import 'package:moonlight_store/screens/Reviews_screen/review_screen.dart';
import 'package:moonlight_store/screens/Sitting_screen/Helper_screen.dart';
import 'package:moonlight_store/screens/Sitting_screen/Setting_screen.dart';
import 'package:moonlight_store/screens/getstart_screen/getstart_screen.dart';
import 'package:moonlight_store/screens/location_screen/location_screen.dart';
import 'package:moonlight_store/screens/MainScreen/main_screen.dart';
import 'package:moonlight_store/screens/wishlist_screen/wishlist_screen.dart';
import 'package:moonlight_store/screens/profile_screen/add_profile_screen.dart';
import 'package:moonlight_store/screens/splash_screen/splash_screen.dart';
import 'package:moonlight_store/screens/register_screen/register_screen.dart';
import 'package:moonlight_store/screens/verify_screen/verify_screen.dart';
import 'package:moonlight_store/screens/allow_notification/allow_notification.dart';
import 'package:moonlight_store/screens/forget_password_screen/forget_password.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => FavoritesProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
      ],
      child: MaterialApp(
        title: 'Moonlight Store',
        theme: ThemeData(primarySwatch: Colors.blue),
        debugShowCheckedModeBanner: false,
        initialRoute: '/Splash',
        routes: {
          '/Splash': (context) => const SplashScreen(),
          '/Getstart': (context) => const GetstartScreen(),
          '/Login': (context) => const LoginScreen(),
          '/Register': (context) => const RegisterScreen(),
          '/ForgetPassword': (context) => const ForgetPassword(),
          '/Verify': (context) => const VerifyScreen(),
          '/Profile': (context) => const AddProfileScreen(),
          '/Location': (context) => const LocationScreen(),
          '/AllowNotification': (context) => const AllowNotification(),
          '/Home': (context) => const MainScreen(),
          '/AllCategory': (context) => const Allcategory(),
          '/Wishlist': (context) => const WishlistScreen(),
          '/Review': (context) => const ReviewScreen(),
          '/Cart': (context) => const CartScreen(),
          '/manage-address': (context) => const ManageAddressScreen(),
          '/AddAddress': (context) => const AddAddressScreen(),
          '/payment-methods': (context) => PaymentMethods(),
          '/my-orders': (context) => MyOrdersScreen(),
          '/eReceipt': (context) => EReceiptScreen(),
          '/my-coupons': (context) => CouponScreen(),
          '/my-wallet': (context) => MywalletScreen(),
          '/settings': (context) => SettingScreen(),
          // '/help-center': (context) => HelpCenterScreen(),
          '/help-center': (context) => const HelpCenterScreen(),
          '/Chat': (context) {
            final args =
                ModalRoute.of(context)!.settings.arguments
                    as Map<String, dynamic>;
            return ChatScreen(
              managerId: args['managerId'],
              managerName: args['managerName'],
              managerPhone: args['managerPhone'],
              managerImage: args['managerImage'],
            );
          },
          // '/eReceipt': (context) {
          //   final checkoutData =
          //       ModalRoute.of(context)!.settings.arguments as CheckoutData;
          //   return EReceipt(checkoutData: checkoutData);
          // },
        },
      ),
    );
  }
}
