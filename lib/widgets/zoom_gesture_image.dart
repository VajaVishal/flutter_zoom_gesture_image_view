import 'package:flutter/material.dart';

class ZoomGestureImage extends StatefulWidget {
  final String imageUrl;

  const ZoomGestureImage({super.key, required this.imageUrl});

  @override
  State<ZoomGestureImage> createState() => _ZoomGestureImageState();
}

class _ZoomGestureImageState extends State<ZoomGestureImage> {
  double scale = 1.0;
  double previousScale = 1.0;
  Offset offset = Offset.zero;
  Offset startFocalPoint = Offset.zero;
  Offset previousOffset = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onScaleStart: (details) {
            previousScale = scale;
            startFocalPoint = details.focalPoint;
            previousOffset = offset;
          },
          onScaleUpdate: (details) {
            setState(() {
              scale = (previousScale * details.scale).clamp(0.1, 100.0);

              final Offset normalizedOffset = (startFocalPoint - previousOffset) / previousScale;
              offset = details.focalPoint - normalizedOffset * scale;
            });
          },
          onScaleEnd: (details) {
            previousScale = scale;
            previousOffset = offset;
          },
          child: ClipRect(
            child: SizedBox(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              child: Transform(
                transform: Matrix4.identity()
                  ..translate(offset.dx, offset.dy)
                  ..scale(scale),
                child: Image.network(
                  widget.imageUrl,
                  fit: BoxFit.cover ,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator());
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(child: Icon(Icons.error, size: 50));
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
