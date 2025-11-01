import 'package:flutter/material.dart';

import 'AuthForm.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TODO',
      theme: ThemeData(
       colorScheme: ColorScheme.fromSwatch(
            backgroundColor: Colors.grey[500],
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Authentication',color: Colors.blue,titleColor: Colors.white),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title,required this.color,required this.titleColor});
  final String title;
  final Color color;
  final Color titleColor;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.color,
        title: Text(widget.title,style:TextStyle(color:widget.titleColor)),
        centerTitle: true,
      ),
      body: const AuthForm(),
    );
  }
}
