import 'package:bookly/core/routing/app_routes_names.dart';
import 'package:bookly/core/utils/app_image_assets.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 45),
      child: Row(
        children: [
          Image.asset(AppImageAssets.logo, height: 30),
          Spacer(),
          IconButton(
            onPressed: () {
              GoRouter.of(context).push(AppRoutesNames.searchBook);
            },
            icon: Icon(FontAwesomeIcons.magnifyingGlass, size: 30),
          ),
        ],
      ),
    );
  }
}
