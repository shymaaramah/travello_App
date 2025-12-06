import 'package:flutter/material.dart';
import 'package:trello_app/constant/constant.dart';

class ButtonWidget extends StatefulWidget {
  const ButtonWidget({super.key, required this.btnName, required this.onpress});
  final String btnName;
  final VoidCallback onpress;

  @override
  State<ButtonWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ButtonWidget> {
  @override
  Widget build(BuildContext context) {
    Screensize.intial(context);
    return Padding(
      padding: EdgeInsets.only(
        left: Screensize.width / 30,
        right: Screensize.height / 40,
      ),
      child: MaterialButton(
        onPressed: widget.onpress,
        color: const Color(0xffFF3951),
        minWidth: Screensize.width,
        height: Screensize.height / 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Screensize.width / 40),
        ),
        child: Text(
          widget.btnName,
          style: TextStyle(
            color: Colors.white,
            fontSize: Screensize.height / 30,
          ),
        ),
      ),
    );
  }
}
