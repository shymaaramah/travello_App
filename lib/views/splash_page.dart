import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';
import 'package:trello_app/views/openning_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 10), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return const OpenningPage();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    return Scaffold(
      backgroundColor: const Color(0xffff3951),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/travello.png"),
            SizedBox(height: Screensize.height / 10),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
