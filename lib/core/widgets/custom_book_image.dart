import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomBookImage extends StatelessWidget {
  const CustomBookImage({
    super.key,
    required this.imageUrl,
  });

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: CachedNetworkImage(
        imageUrl:imageUrl,
        fit: BoxFit.fill,
        width: double.infinity,
        height: double.infinity,
        placeholder: (context, url) =>
            Container(color: Colors.grey[300]),
        errorWidget: (context, url, error) =>
            const Icon(Icons.error, size: 40,),
      ),
    );
  }
}
