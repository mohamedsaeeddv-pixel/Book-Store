import 'package:book_store/core/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';

class FeatureBookItem extends StatelessWidget {
  final String imageUrl;
  final Widget? playIcon;

  const FeatureBookItem({
    super.key,
    required this.imageUrl,
    this.playIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.5 / 4,
      child: Stack(
        children: [
          CustomBookImage(imageUrl: imageUrl),
          if (playIcon != null)
            Positioned(
              bottom: 8,
              right: 8,
              child: playIcon!,
            ),
        ],
      ),
    );
  }
}

