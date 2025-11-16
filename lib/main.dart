import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:login_page/screens/login_screen.dart';
import 'package:login_page/screens/registration_screen.dart';
import 'package:login_page/services/auth_service.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthService(),
      child: MaterialApp(
        title: "Login Page",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => LoginScreen(),
          '/register': (context) => RegistrationScreen(),
        },
      ),
    );
  }
}