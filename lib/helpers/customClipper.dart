import 'package:flutter/material.dart';

class OrangeBlobClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
     double sx(double v) => size.width * (v / 100.0);
     double sy(double v) => size.height * (v / 100.0);

    final Path path = Path();

    // Start: M23.4,-10.5
    path.moveTo(sx(23.4), sy(-10.5));

    // C26.2,0.8 21.3,11.8 13.9,16.6
    path.cubicTo(
      sx(26.2), sy(0.8),
      sx(21.3), sy(11.8),
      sx(13.9), sy(16.6),
    );

    // C6.4,21.4 -3.6,20.1 -14.3,13.7
    path.cubicTo(
      sx(6.4), sy(21.4),
      sx(-3.6), sy(20.1),
      sx(-14.3), sy(13.7),
    );

    // C-24.9,7.4 -36.2,-4 -33.9,-14.7
    path.cubicTo(
      sx(-24.9), sy(7.4),
      sx(-36.2), sy(-4.0),
      sx(-33.9), sy(-14.7),
    );

    // C-31.6,-25.4 -15.8,-35.4 -2.7,-34.5
    path.cubicTo(
      sx(-31.6), sy(-25.4),
      sx(-15.8), sy(-35.4),
      sx(-2.7), sy(-34.5),
    );

    // C10.3,-33.6 20.7,-21.9 23.4,-10.5
    path.cubicTo(
      sx(10.3), sy(-33.6),
      sx(20.7), sy(-21.9),
      sx(23.4), sy(-10.5),
    );

    path.close();

    // Apply SVG's translate(50,50) → center the blob
    final Offset center = Offset(size.width / 2, size.height / 2);
    return path.shift(center - const Offset(50, 50));
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}