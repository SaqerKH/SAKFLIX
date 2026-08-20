import 'package:flutter/material.dart';

import 'custom_colors.dart';

class CustomTextField extends StatefulWidget {
  String text;
  IconData icon;
  bool obscure = false;
  final controller;
  final String? Function(String?)? validator;
  bool? isPassword;

  CustomTextField({
    super.key,
    required this.text,
    required this.icon,
    required this.obscure,
    required this.controller,
    this.validator,
    this.isPassword = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.obscure,
      cursorColor: CustomColors.red,
      decoration: InputDecoration(
        helperText: ' ',
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 0),
          borderRadius: BorderRadius.circular(7),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 0),
          borderRadius: BorderRadius.circular(7),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: CustomColors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 0, color: CustomColors.red),
          borderRadius: BorderRadius.circular(7),
        ),
        filled: true,
        fillColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return Color(0xff241316).withValues(alpha: 0.6);
          }
          return Color(0xff272828);
        }),
        hint: Text(
          "${widget.text}",
          style: TextStyle(color: CustomColors.grey, fontSize: 14),
        ),
        prefixIcon: Icon(widget.icon, color: CustomColors.grey, size: 20),
        suffixIcon: widget.isPassword!
            ? IconButton(
                onPressed: () {
                  widget.obscure == true
                      ? setState(() {
                          widget.obscure = false;
                        })
                      : setState(() {
                          widget.obscure = true;
                        });
                },
                constraints: BoxConstraints(maxHeight: 20, maxWidth: 20),
                icon: Icon(
                  Icons.remove_red_eye,
                  color: CustomColors.grey,
                  size: 20,
                ),
              )
            : null,
      ),
      style: TextStyle(color: CustomColors.white),
      textAlignVertical: TextAlignVertical.center,
    );
  }
}
