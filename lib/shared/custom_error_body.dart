import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomeErrorBody extends StatelessWidget {
  final String errorMessage;
  const CustomeErrorBody({super.key, required this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(errorMessage,style: Styles.textstyle16,));
  }
}