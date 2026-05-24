import 'package:flutter/material.dart';

//import 'package:quote/pagess/screen.dart';
import 'package:quotess/pagess/screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: QuoteGenerator(),
    );
  }
}


class QuoteGenerator extends StatelessWidget {
  const QuoteGenerator({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap:()=> Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context){
            return QuotePages();
          }),),
        child: Padding(
          padding: const EdgeInsets.all(80),
          child: Center(
            child: Icon(Icons.format_quote_sharp,
            size: 180,
            color: Colors.white,),
          ),
        )



        // Center(
        //     child: Image.asset('lib/images/download.png')),
      ),
    );
  }
}
