import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomBookImage extends StatelessWidget {
  final double aspectRatio;
  final String imageUrl;

  const CustomBookImage({
    super.key,
    required this.imageUrl,
    required this.aspectRatio,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          placeholder: (_, _) => const ColoredBox(
            color: Colors.grey,
          ),
          errorWidget: (_, _, _) =>
              const Icon(Icons.error_outline),
        ),
      ),
    );
  }
}