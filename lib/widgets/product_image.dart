import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.url,
    this.height = 180,
    this.width,
    this.radius = 16,
  });
  final String url;
  final double height;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(url);
    final isNetwork =
        uri != null && (uri.scheme == 'https' || uri.scheme == 'http');
    Widget fallback() => Container(
      color: const Color(0xFFE7EFEB),
      alignment: Alignment.center,
      child: const Icon(
        Icons.storefront_rounded,
        size: 48,
        color: Color(0xFF58917E),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        width: width,
        child: url.startsWith('assets/')
            ? Image.asset(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback(),
              )
            : isNetwork
            ? Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback(),
              )
            : fallback(),
      ),
    );
  }
}
