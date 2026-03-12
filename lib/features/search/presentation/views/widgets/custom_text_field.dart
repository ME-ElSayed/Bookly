import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomTextfield extends StatelessWidget {
  final Function(String) onSumbit;

  const CustomTextfield({super.key, required this.onSumbit});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onSubmitted: onSumbit,
      decoration: InputDecoration(
        hintText: "Search for a book...",
        prefixIcon: Opacity(
          opacity: .7,
          child: Icon(FontAwesomeIcons.magnifyingGlass, size: 22),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
