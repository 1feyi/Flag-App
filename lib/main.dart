import 'package:flag_app/home.dart';
import 'package:flag_app/provider/themeprovider.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( 
    ChangeNotifierProvider(
      create:(_) => ThemeProvider(),
      child:      MainApp()
      )
    );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        body: HomeScreen()
      ),
    );
  }
}
