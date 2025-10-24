import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  HomeScreen({super.key});


  final themeProvider = StateProvider<bool>((ref)=> false);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(themeProvider);
    return Scaffold(
      backgroundColor: isDarkMode?  Colors.grey[900]: Colors.grey[200],
      appBar: 
      AppBar(title: Text("FLAGGED", 
      style: TextStyle(color: const Color.fromARGB(255, 204, 102, 136)),),
       backgroundColor: isDarkMode ? Colors.grey[900]: Colors.grey[200],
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
           ref.read(themeProvider.notifier).state = !isDarkMode;
        }, child: Text(isDarkMode ? "Switch to Light Mode" : "Switch to Dark Mode")
        ),
        ],
        )
      )   
    );
  }
}