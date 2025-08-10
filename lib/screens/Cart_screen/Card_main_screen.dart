import 'package:flutter/material.dart';

class CardMainScreen extends StatefulWidget {
  const CardMainScreen({super.key});

  @override
  State<CardMainScreen> createState() => _CardMainScreenState();
}

class _CardMainScreenState extends State<CardMainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart')),
      body: Center(child: Text('Cart is empty')),
    );
  }
}
