import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';

class NameTextWidget extends StatefulWidget {
  const NameTextWidget({
    super.key,
    required this.controller,
    required this.formKey,
    required this.label,
    required this.icon,
  });
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String label;
  final IconData icon;

  @override
  State<NameTextWidget> createState() => _NameTextWidgetState();
}

class _NameTextWidgetState extends State<NameTextWidget> {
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
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Screensize.width / 25),
                ),
                labelText: widget.label,
                labelStyle: const TextStyle(color: Colors.grey),
                suffixIcon: Icon(widget.icon),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter Recuired Field';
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
