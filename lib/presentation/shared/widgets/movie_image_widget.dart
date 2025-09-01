import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class MovieImageWidget extends StatelessWidget {
  const MovieImageWidget({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String? imageUrl;
  final double? height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) {
      return Container(
        height: height,
        width: width,
        color: Colors.grey[300],
        child: const Center(
          child: Icon(
            Icons.broken_image,
            color: Colors.grey,
            size: 30,
          ),
        ),
      );
    }

    Widget imageWidget = CachedNetworkImage(
      imageUrl: imageUrl!,
      height: height,
      width: width,
      fit: fit,
      placeholder: (context, url) => Container(
        height: height,
        width: width,
        color: Colors.grey[300],
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        height: height,
        width: width,
        color: Colors.grey[400],
        child: const Center(
          child: Icon(
            Icons.broken_image,
            color: Colors.grey,
            size: 30,
          ),
        ),
      ),
    );

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    }

    return imageWidget;
  }
}
