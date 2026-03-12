import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookRating extends StatelessWidget {
  final MainAxisAlignment mainAxisAlignment;
  final String rating;
  final int ratingCount;

  const BookRating({
    super.key,
    required this.rating,
    required this.ratingCount,
    required this.mainAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: mainAxisAlignment,
      children: [
        const Icon(FontAwesomeIcons.solidStar, color: Colors.amber, size: 15),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            (rating == "NOT_MATURE") ? "3" : rating,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Styles.textstyle16,
          ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            "($ratingCount)",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Styles.textstyle14,
          ),
        ),
      ],
    );
  }
}
