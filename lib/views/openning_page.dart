import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trello_app/constant/constant.dart';
import 'package:trello_app/views/onbording_page.dart';
import 'package:trello_app/views/sign_in_page.dart';

class OpenningPage extends StatefulWidget {
  const OpenningPage({super.key});

  @override
  State<OpenningPage> createState() => _OpenningPageState();
}

class _OpenningPageState extends State<OpenningPage> {
  int currentindex = 0;
  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: pageController,
            onPageChanged: (index) {
              setState(() {
                currentindex = index;
              });
            },
            children: const [
              OnbordingPage(
                img: 'assets/images/explore.png',
                title: 'Explore the world easily',
                subTitle: 'To your desire',
              ),
              OnbordingPage(
                img: 'assets/images/reach.png',
                title: 'Reach the unknown spot',
                subTitle: 'To your destination',
              ),
              OnbordingPage(
                img: 'assets/images/make.png',
                title: 'Make connects with Travello',
                subTitle: 'To your dream trip',
              ),
            ],
          ),
          Positioned(
            bottom: Screensize.height / 4.5,
            left: Screensize.width / 20,
            child: SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: ExpandingDotsEffect(
                activeDotColor: Colors.red,
                dotColor: Colors.grey.shade300,
                dotHeight: 8,
                dotWidth: 8,
                spacing: 4,
              ),
            ),
          ),
          Positioned(
            top: Screensize.height / 1.2,
            left: Screensize.width / 1.3,
            child: GestureDetector(
              onTap: () {
                if (currentindex == 2) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => (const SignInPage()),
                    ),
                  );
                } else {
                  pageController.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                }
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
