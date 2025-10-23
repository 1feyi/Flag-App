import 'package:provider/provider.dart';
import 'provider/themeprovider.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
     final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      backgroundColor: themeProvider.isDarkMode?  Colors.grey[900]: Colors.grey[200],
      appBar: 
      AppBar(title: Text("FLAGGED", 
      style: TextStyle(color: const Color.fromARGB(255, 204, 102, 136)),),
       backgroundColor: themeProvider.isDarkMode ? Colors.grey[900]: Colors.grey[200],
       elevation: 10,
       ),
      body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 300,
          child: TextFormField(
            decoration:InputDecoration(
              labelText: 'Enter your name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8)
              )
               
            ),
          ),
        ),
        const SizedBox( height: 40,),

        ElevatedButton(onPressed: (){
         themeProvider.toggleTheme();
        }, child: Text(themeProvider.isDarkMode ? "Switch to Light Mode" : "Switch to Dark Mode")
        ),
        ],
        )
      )   
    );
  }
}