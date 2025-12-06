import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';
import 'package:trello_app/views/sign_up_page.dart';
import 'package:trello_app/views/verify_page.dart';
import 'package:trello_app/widgets/button_widget.dart';
import 'package:trello_app/widgets/name_text_widget.dart';
import 'package:trello_app/widgets/password_text_widget.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> emailFormKey = GlobalKey<FormState>();
  TextEditingController passController = TextEditingController();
  GlobalKey<FormState> passFormKey = GlobalKey<FormState>();
  bool remember = false;
  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(Screensize.width / 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Image.asset('assets/images/signin.png', height: 150),
                  Text(
                    'Welcome Back',
                    style: TextStyle(
                      fontSize: Screensize.height / 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Sign in to access your account',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ],
              ),

              SizedBox(height: Screensize.height / 10),
              NameTextWidget(
                controller: emailController,
                formKey: emailFormKey,
                label: 'Enter your Email',
                icon: Icons.email_outlined,
              ),
              SizedBox(height: Screensize.height / 50),
              PasswordTextWidget(
                controller: passController,
                formKey: passFormKey,
                label: 'Password',
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: remember,
                        onChanged: (bool? newValue) {
                          setState(() {
                            remember = newValue ?? false;
                          });
                        },
                      ),
                      const Text("Remember me"),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Forget password ?",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
              SizedBox(height: Screensize.height / 5),
              ButtonWidget(
                btnName: 'Next >',
                onpress: () {
                  String enteredEmail = emailController.text.trim();
                  String enteredPassword = passController.text.trim();
                  bool isValidUser = users.any(
                    (user) =>
                        user["email"] == enteredEmail &&
                        user["password"] == enteredPassword,
                  );
                  if (emailFormKey.currentState!.validate() &&
                      passFormKey.currentState!.validate()) {
                    if (isValidUser) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return const VerifyPage();
                          },
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Email or Password is incorrect"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("New Member?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Register Now",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

List<Map<String, String>> users = [
  {"email": "shymaa@gmail.com", "password": "asd12345"},
  {"email": "ahmed@gmail.com", "password": "54321asd"},
  {"email": "ali@gmail.com", "password": "admin123456"},
];
