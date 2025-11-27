import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
class animeate extends StatefulWidget {
  const animeate({super.key});

  @override
  State<animeate> createState() => _animeateState();
}

class _animeateState extends State<animeate> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Lottie.asset("assets/images/Cycling.json"),
    );
  }
}
