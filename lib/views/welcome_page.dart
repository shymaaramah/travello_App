import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: Screensize.height / 7,
            right: Screensize.width / 2.6,
            child: Text(
              "Welcome to Home",
              style: TextStyle(
                fontSize: Screensize.width / 15,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: Screensize.height / 2.5,
            left: Screensize.width / 10,
            child: Image.asset('assets/images/welcome.png'),
          ),
        ],
      ),
    );
  }
}
