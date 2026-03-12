import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/material.dart';

class NoBooksBody extends StatelessWidget {
  const NoBooksBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Start Search Book", style: Styles.textstyle18));
  }
}
