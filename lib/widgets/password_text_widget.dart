import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';

class PasswordTextWidget extends StatefulWidget {
  const PasswordTextWidget({
    super.key,
    required this.controller,
    required this.formKey,
    required this.label,
  });
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String label;

  @override
  State<PasswordTextWidget> createState() => _PasswordTextWidgetState();
}

bool isobscure = true;

class _PasswordTextWidgetState extends State<PasswordTextWidget> {
  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    return Form(
      key: widget.formKey,
      child: Padding(
        padding: EdgeInsets.only(
          left: Screensize.width / 30,
          right: Screensize.height / 40,
        ),
        child: Column(
          children: [
            TextFormField(
              controller: widget.controller,
              obscureText: isobscure,
              obscuringCharacter: '*',

              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Screensize.width / 25),
                ),
                labelText: widget.label,
                labelStyle: const TextStyle(color: Colors.grey),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isobscure = !isobscure;
                    });
                  },
                  icon: isobscure
                      ? const Icon(Icons.visibility_off)
                      : const Icon(Icons.visibility),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty || value.length < 6) {
                  return 'Password at least be 6 character';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}
