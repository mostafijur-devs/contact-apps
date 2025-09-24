// // lib/main.dart
// import 'package:contack_app/providers/customer_provider.dart';
// import 'package:contack_app/providers/odrer_provider.dart';
// import 'package:contack_app/providers/order_item_provider.dart';
// import 'package:contack_app/providers/product_provider.dart';
// import 'package:contack_app/screens/home_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// void main() {
//   WidgetsFlutterBinding.ensureInitialized(); // Crucial for database operations
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         // Provide all your ChangeNotifiers here
//         ChangeNotifierProvider(create: (context) => CustomerProvider()),
//         ChangeNotifierProvider(create: (context) => ProductProvider()),
//         ChangeNotifierProvider(create: (context) => OrderProvider()),
//         ChangeNotifierProvider(create: (context) => OrderItemProvider()),
//       ],
//       child: MaterialApp(
//         title: 'Multi-Datatable App',
//         theme: ThemeData(
//           primarySwatch: Colors.blue,
//           visualDensity: VisualDensity.adaptivePlatformDensity,
//         ),
//         home: const HomeScreen(), // Set your initial screen
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart'; // app_links প্যাকেজ ইম্পোর্ট করুন
import 'dart:async';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _latestLink = 'No Link Yet';
  late AppLinks _appLinks; // AppLinks ইনস্ট্যান্স
  StreamSubscription? _appLinksSubscription; // স্ট্রিম সাবস্ক্রিপশন

  @override
  void initState() {
    super.initState();
    _appLinks = AppLinks(); // AppLinks এর ইনস্ট্যান্স তৈরি করুন
    _initDeepLinks();
  }

  @override
  void dispose() {
    _appLinksSubscription?.cancel(); // স্ট্রিম সাবস্ক্রিপশন বাতিল করুন
    super.dispose();
  }

  Future<void> _initDeepLinks() async {
    // 1. অ্যাপ চালু হওয়ার সময় প্রাথমিক ডিপ লিঙ্ক ধরুন
    final uri = await _appLinks.getInitialLink();
    if (uri != null) {
      setState(() {
        _latestLink = uri.toString();
      });
      _handleDeepLink(uri);
    }

    // 2. অ্যাপ চলাকালীন নতুন ডিপ লিঙ্ক ইভেন্টগুলি শুনুন
    _appLinksSubscription = _appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        setState(() {
          _latestLink = uri.toString();
        });
        _handleDeepLink(uri);
      }
    }, onError: (Object err) {
      print('Error receiving URI: $err');
    });
  }

  void _handleDeepLink(Uri uri) {
    // এখানে আপনার ডিপ লিঙ্ক হ্যান্ডলিং লজিক লিখুন।
    // uri.path, uri.queryParameters ইত্যাদি ব্যবহার করে নির্দিষ্ট স্ক্রিনে নেভিগেট করুন।
    print('Deep Link received: $uri');

    // উদাহরণস্বরূপ:
    if (uri.pathSegments.contains('product') && uri.queryParameters.containsKey('id')) {
      String productId = uri.queryParameters['id']!;
      Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => ProductDetailPage(productId: productId),
      ));
    } else if (uri.pathSegments.contains('profile')) {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => ProfilePage(),
      ));
    } else {
      print('Unknown deep link: $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: ,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('App Links Test'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Latest Deep Link:'),
              Text(_latestLink),
            ],
          ),
        ),
      ),
    );
  }
}

// এটি আপনার অ্যাপের অন্যান্য পেজ (যেমন ProductDetailPage, ProfilePage)
// আপনার প্রোজেক্টে এই উইজেটগুলি তৈরি করতে হবে।
class ProductDetailPage extends StatelessWidget {
  final String productId;
  ProductDetailPage({required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product $productId')),
      body: Center(child: Text('This is product detail page for ID: $productId')),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile Page')),
      body: Center(child: Text('This is your profile page.')),
    );
  }
}