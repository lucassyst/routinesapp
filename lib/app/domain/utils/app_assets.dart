import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

class AppAssets {
  static Map<String, String> images = {
    'logo': 'assets/images/tupy_logo.png',
    'red_cross_check': 'assets/images/red_cross_check.png',
    'black_cross_check': 'assets/images/black_cross_check.png',
  };

  static Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  static Future<Uint8List> getBytesFromCanvas(
      int width, int height, Color color) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;
    canvas.drawLine(const Offset(0, 0), const Offset(35, 35), paint);
    canvas.drawLine(const Offset(35, 0), const Offset(0, 35), paint);
    final img = await pictureRecorder.endRecording().toImage(width, height);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  }

  static Future<Uint8List> markerIconRed() async {
    return await AppAssets.getBytesFromAsset(
        AppAssets.images['red_cross_check']!, 50);
  }

  static Future<Uint8List> markerIconBlack() async {
    return await AppAssets.getBytesFromAsset(
        AppAssets.images['black_cross_check']!, 50);
  }
}
