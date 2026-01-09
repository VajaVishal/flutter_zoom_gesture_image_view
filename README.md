# ZoomGestureImageView
A simple Flutter project that demonstrates how to create a **Zoom & Gesture Image View**
using **network images** with support for:

- Pinch to Zoom
- Pan (Drag)
- Smooth scaling
- Network image loading
- Error handling

This project is designed as a **simple Flutter app**, but the widget is reusable
and can later be converted into a Flutter package/library.

---

## 📱 Features

- 🔍 Pinch to zoom in/out
- ✋ Drag image when zoomed
- 🌐 Load image from network
- ⏳ Loading indicator
- ❌ Error fallback icon
- 📐 Full screen image (no extra top/bottom space)

---
## ✨ Preview
![screen-20260109-1820572](https://github.com/user-attachments/assets/c55b7c03-970d-41d5-a359-999428df6668)

---
## ✨ Installation
Add this to your package's pubspec.yaml file:
```
dependencies:
  flutter_zoom_gesture_image_view:
    path: ../flutter_zoom_gesture_image_view  # For local development
```
from git:
```
dependencies:
  flutter_zoom_gesture_image_view:
    git:
      url: https://github.com/yourusername/flutter_zoom_gesture_image_view.git  # Your github path
``` 
Then run:
```
flutter pub get
```
---
## 📂 Project Structure
```
lib/
│
├── main.dart
├── screens/
│ └── home_screen.dart
│
└── widgets/
└── zoom_gesture_image.dart
```
---
## 🧩 ZoomGestureImage Widget Usage
##### Import
```
import 'widgets/zoom_gesture_image.dart';
```
##### Use in UI
```
ZoomGestureImage(
  imageUrl: 'https://picsum.photos/600/800',
)
```
---
## 🧠 Widget Logic Overview
- Uses GestureDetector with:
 - onScaleStart
 - onScaleUpdate
 - onScaleEnd
- Uses Matrix4 for:
 - Scaling (zoom)
 - Translation (pan)
 - BoxFit.cover to avoid extra spacing
 - LayoutBuilder for full-screen constraints
---

## 🛠️ Customization
##### You can easily add:
- ✅ Double tap to zoom
- ✅ Min / Max zoom limits
- ✅ Reset zoom animation
- ✅ Boundary restrictions
- ✅ Background color or blur
---
## Example
```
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
```
---
## 📜 License
MIT License
```
Copyright (c) 2025 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy  
of this software and associated documentation files (the "Software"), to deal  
in the Software without restriction, including without limitation the rights  
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell  
copies of the Software, and to permit persons to whom the Software is  
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all  
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED **"AS IS"**, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,  
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```
---
