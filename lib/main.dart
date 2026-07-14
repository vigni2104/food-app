import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

import 'View/Splash_Screen.dart';
import 'View/Login_Screen.dart';
import 'View/Signup_Screen.dart';
import 'View/Location_Screen.dart';
import 'View/home_screen.dart';
import 'View/search_screen.dart';
import 'View/cart_screen.dart';
import 'View/history_screen.dart';
import 'View/profile_screen.dart';
import 'View/menu_screen.dart';
import 'View/favorite_screen.dart';

import 'View_model/address_viewmodel.dart';
import 'View_model/location_viewmodel.dart';
import 'View_model/login_viewmodel.dart';
import 'View_model/product_viewmodel.dart';
import 'View_model/sign_viewmodel.dart';
import 'View_model/splash_viewmodel.dart';

import 'admin/admin_add_menu.dart';
import 'admin/admin_allmenu.dart';
import 'admin/admin_dispatch.dart';
import 'admin/admin_login.dart';
import 'admin/admin_menu.dart';
import 'admin/admin_newuser.dart';
import 'admin/admin_pendingorder.dart';
import 'admin/admin_profile.dart';
import 'admin/admin_signup.dart';
import 'admin/admin_splash.dart';

import 'admin_viewmodel/admin_location_viewmodel.dart';
import 'admin_viewmodel/admin_loginviewmodel.dart';
import 'admin_viewmodel/admin_orderitems.dart';
import 'admin_viewmodel/admin_pending.dart';
import 'admin_viewmodel/admin_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashViewModel()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => SignupViewModel()),
        ChangeNotifierProvider(create: (_) => LocationViewModel()),
        ChangeNotifierProvider(create: (_) => ProductViewmodel()),
        ChangeNotifierProvider(create: (_) => AddressViewmodel()),
        ChangeNotifierProvider(create: (_) => AdminViewModel()),
        ChangeNotifierProvider(create: (_) => AdminLoginViewModel()),
        ChangeNotifierProvider(create: (_) => AdminPendingModel()),
        ChangeNotifierProvider(create: (_) => AdminLocationViewModel()),
        ChangeNotifierProvider(create: (_) => OrderViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Splash Screen First
      home: const SplashScreen(),

      routes: {
        "/login": (context) => const LoginScreen(),
        "/signup": (context) => const SignupScreen(),
        "/location": (context) => const SetLocationScreen(),
        "/home": (context) => const HomeScreen(),
        "/search": (context) => const SearchScreen(),
        "/cart": (context) => const CartScreen(),
        "/history": (context) => const HistoryScreen(),
        "/profile": (context) => const ProfileScreen(),
        "/menu": (context) => const MenuScreen(),
        "/favorite": (context) => const FavoriteScreen(),

        "/adminSplash": (context) => const AdminSplashScreen(),
        "/adminLogin": (context) => const AdminLoginScreen(),
        "/adminSignup": (context) => const AdminSignupScreen(),
        "/adminHome": (context) => const AdminHomeScreen(),
        "/addMenu": (context) => const AddMenuScreen(),
        "/allMenu": (context) => const AllMenuScreen(),
        "/adminProfile": (context) => const AdminProfileScreen(),
        "/createUser": (context) => const CreateUserScreen(),
        "/orderDispatch": (context) => const OrderDispatchScreen(),
        "/pending": (context) => const AdminPendingOrdersScreen(),
      },
    );
  }
}
