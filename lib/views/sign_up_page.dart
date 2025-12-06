import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';
import 'package:trello_app/views/sign_in_page.dart';
import 'package:trello_app/widgets/button_widget.dart';
import 'package:trello_app/widgets/name_text_widget.dart';
import 'package:trello_app/widgets/password_text_widget.dart';
import 'package:trello_app/widgets/phone_text_widget.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController eemailController = TextEditingController();
  GlobalKey<FormState> eemailFormKey = GlobalKey<FormState>();
  TextEditingController passController = TextEditingController();
  GlobalKey<FormState> passFormKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  GlobalKey<FormState> nameFormKey = GlobalKey<FormState>();
  TextEditingController phoneController = TextEditingController();
  GlobalKey<FormState> phoneFormKey = GlobalKey<FormState>();
  bool agreeTerms = false;
  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: Screensize.height,
            child: Stack(
              children: [
                Positioned(
                  top: Screensize.height / 30,
                  left: Screensize.width / 5,
                  child: Image.asset('assets/images/signin.png'),
                ),
                Positioned(
                  top: Screensize.height / 4.8,
                  left: Screensize.width / 2.9,
                  child: Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: Screensize.width / 16,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  top: Screensize.height / 4.1,
                  left: Screensize.width / 3,
                  child: Text(
                    'by creating a free account',
                    style: TextStyle(
                      fontSize: Screensize.width / 35,
                      color: Colors.black,
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      children: [
                        NameTextWidget(
                          controller: nameController,
                          formKey: nameFormKey,
                          label: 'Full Name',
                          icon: Icons.person,
                        ),
                        NameTextWidget(
                          controller: eemailController,
                          formKey: eemailFormKey,
                          label: 'Valid Email',
                          icon: Icons.email_outlined,
                        ),
                        PhoneTextWidget(
                          phonecontroller: phoneController,
                          phoneformKey: phoneFormKey,
                          label: 'Phone Number',
                          icon: Icons.phone_android,
                        ),
                        PasswordTextWidget(
                          controller: passController,
                          formKey: passFormKey,
                          label: 'Strong Password',
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Checkbox(
                          value: agreeTerms,
                          onChanged: (bool? newValue) {
                            setState(() {
                              agreeTerms = newValue ?? false;
                            });
                          },
                        ),
                        Text(
                          "By checking the box you agree to our",
                          style: TextStyle(fontSize: Screensize.width / 40),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "Terms",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: Screensize.width / 45,
                            ),
                          ),
                        ),
                        Text(
                          "and",
                          style: TextStyle(fontSize: Screensize.width / 35),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            " Conditions",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: Screensize.width / 45,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Screensize.height / 5),
                    Column(
                      children: [
                        ButtonWidget(
                          btnName: 'Next >',
                          onpress: () {
                            if (eemailFormKey.currentState!.validate() &&
                                passFormKey.currentState!.validate() &&
                                nameFormKey.currentState!.validate() &&
                                phoneFormKey.currentState!.validate()) {
                              users.add({
                                "email": eemailController.text.trim(),
                                "password": passController.text.trim(),
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Account created successfully"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return const SignInPage();
                                  },
                                ),
                              );
                            }
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already a member?',
                              style: TextStyle(
                                fontSize: Screensize.width / 35,
                                color: Colors.black,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return const SignInPage();
                                    },
                                  ),
                                );
                              },
                              child: Text(
                                "Login in",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: Screensize.width / 30,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

List<Map<String, String>> users = [
  {"email": "admin@gmail.com", "password": "admin123"},
  {"email": "shymaa@gmail.com", "password": "asd12345"},
];
