import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';

class PhoneTextWidget extends StatefulWidget {
  const PhoneTextWidget({
    super.key,
    required this.phonecontroller,
    required this.phoneformKey,
    required this.label,
    required this.icon,
  });
  final TextEditingController phonecontroller;
  final GlobalKey<FormState> phoneformKey;
  final String label;
  final IconData icon;

  @override
  State<PhoneTextWidget> createState() => _PhoneTextWidgetState();
}

class _PhoneTextWidgetState extends State<PhoneTextWidget> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.phoneformKey,
      child: Padding(
        padding: EdgeInsets.only(
          left: Screensize.width / 30,
          right: Screensize.height / 40,
        ),
        child: Column(
          children: [
            TextFormField(
              keyboardType: TextInputType.phone,
              controller: widget.phonecontroller,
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
