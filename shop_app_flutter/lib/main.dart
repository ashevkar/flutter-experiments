import 'package:flutter/material.dart';
import 'package:shop_app_flutter/Home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      title: 'Spopping App',
      theme: ThemeData(

        fontFamily: 'Lato', 
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 183, 28, 28),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            
          ),
          prefixIconColor: Color.fromRGBO(119, 119, 119, 1)

      ),
      ),
      home: HomePage(),
      
    );
  }
}