import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trello_app/constant/constant.dart';
import 'package:trello_app/views/sign_in_page.dart';
import 'package:trello_app/views/welcome_page.dart';
import 'package:trello_app/widgets/button_widget.dart';

class VerifyPage extends StatefulWidget {
  const VerifyPage({super.key});

  @override
  State<VerifyPage> createState() => _VerifyPageState();
}

final List<TextEditingController> otpControllers = List.generate(
  6,
  (index) => TextEditingController(),
);
final List<FocusNode> otpFocusNodes = List.generate(6, (index) => FocusNode());

class _VerifyPageState extends State<VerifyPage> {
  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    String label = 'contact.uiuxexperts@gmail.com';
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Screensize.width / 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Screensize.height / 10),
                Text(
                  textAlign: TextAlign.start,
                  'Almost there',
                  style: TextStyle(
                    fontSize: Screensize.width / 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: Screensize.height / 25),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text:
                            "Please enter the 6-digit code sent to your email",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: Screensize.width / 20,
                        ),
                      ),
                      TextSpan(
                        text: label,
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: Screensize.width / 20,
                        ),
                      ),
                      TextSpan(
                        text: "for verification.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: Screensize.width / 20,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: Screensize.height / 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (index) {
                    return SizedBox(
                      width: Screensize.width / 8,
                      child: TextField(
                        textAlign: TextAlign.center,
                        controller: otpControllers[index],
                        focusNode: otpFocusNodes[index],
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(1),
                        ],
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey[200],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (value) {
                          if (value.isNotEmpty && index < 5) {
                            FocusScope.of(
                              context,
                            ).requestFocus(otpFocusNodes[index + 1]);
                          } else if (value.isEmpty && index > 0) {
                            FocusScope.of(
                              context,
                            ).requestFocus(otpFocusNodes[index - 1]);
                          }
                        },
                      ),
                    );
                  }),
                ),
                SizedBox(height: Screensize.height / 7),
                Column(
                  children: [
                    ButtonWidget(
                      btnName: 'Verifey',
                      onpress: () {
                        String enteredOtp = otpControllers
                            .map((c) => c.text)
                            .join();
                        String correctOtp = "123456";
                        if (enteredOtp == correctOtp) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Color(0xffff3951),
                              content: Text(
                                "Verification Successful",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WelcomePage(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Color(0xffff3951),
                              content: Text("Invalid OTP, please try again"),
                            ),
                          );
                        }
                      },
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Didn’t receive any code? Resend Again',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: Screensize.width / 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      'Request a new code in',
                      style: TextStyle(
                        fontSize: Screensize.width / 30,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Screensize.height / 10),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const SignInPage();
                        },
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(Screensize.width / 30),
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
