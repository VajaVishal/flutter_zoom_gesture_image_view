import 'package:flutter/material.dart';
import 'package:flutter_zoom_gesture_image_view/widgets/zoom_gesture_image.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Zoom & Gesture Image View'),centerTitle: true,),
      body: Center(
        child: ZoomGestureImage(imageUrl: 'https://picsum.photos/400/600'),
      ),
    );
  }
}
