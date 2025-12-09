import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MascotWidget extends StatefulWidget {
  final String mascotUrl;
  final double size;
  final bool animate;

  const MascotWidget({
    super.key,
    required this.mascotUrl,
    this.size = 150,
    this.animate = true,
  });

  @override
  State<MascotWidget> createState() => _MascotWidgetState();
}

class _MascotWidgetState extends State<MascotWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    if (widget.animate) {
      _controller = AnimationController(
        duration: const Duration(seconds: 2),
        vsync: this,
      )..repeat(reverse: true);

      _animation = Tween<double>(begin: -5, end: 5).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      );
    }
  }

  @override
  void dispose() {
    if (widget.animate) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mascotImage = widget.mascotUrl.isEmpty
        ? Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              size: 80,
              color: Colors.grey,
            ),
          )
        : CachedNetworkImage(
            imageUrl: widget.mascotUrl,
            width: widget.size,
            height: widget.size,
            placeholder: (context, url) => Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error,
                size: 40,
                color: Colors.grey,
              ),
            ),
          );

    if (!widget.animate) {
      return mascotImage;
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: mascotImage,
    );
  }
}
