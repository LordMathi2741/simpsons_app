import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:simpsons/common/ui/constants/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  frases[Random().nextInt(frases.length)],
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge,
                textAlign: TextAlign.center,
              )
            ],
          ),
          Positioned(
            left: 250,
              child: Image.asset(
                  "assets/images/donnut.jpg",
                width: 300,
              )
          ),
          Positioned(
              left: -150,
              top: 700,
              child: Image.asset(
                "assets/images/donnut.jpg",
                width: 300,
              )
          )
        ],
      ),
    );
  }
}
