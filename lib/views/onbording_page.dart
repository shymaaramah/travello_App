import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';

class OnbordingPage extends StatelessWidget {
  const OnbordingPage({
    super.key,
    required this.img,
    required this.title,
    required this.subTitle,
  });
  final String img;
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            SizedBox(height: Screensize.height / 8),
            Image.asset(
              img,
              height: Screensize.height / 3,
              width: Screensize.width / 1.5,
            ),
            SizedBox(height: Screensize.height / 6),
            Padding(
              padding: EdgeInsets.only(
                left: Screensize.width / 30,
                right: Screensize.width / 2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: Screensize.width / 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subTitle,
                    style: TextStyle(
                      fontSize: Screensize.width / 28,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
