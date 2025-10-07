import 'dart:math' as math;
import 'package:flutter/material.dart';

class LoadingAnimatedButton extends StatefulWidget {
  final Duration duration;
  final Widget child;
  final Function() onTap;
  final double width;
  final double height;

  final Color color;
  final double borderRadius;
  final Color borderColor;
  final double borderWidth;

  const LoadingAnimatedButton({
    Key? key,
    required this.child,
    required this.onTap,
    this.width = 200,
    this.height = 50,
    this.color = Colors.indigo,
    this.borderColor = Colors.white,
    this.borderRadius = 15.0,
    this.borderWidth = 2.5,
    this.duration = const Duration(milliseconds: 1500),
  }) : super(key: key);

  @override
  State<LoadingAnimatedButton> createState() => _LoadingAnimatedButtonState();
}

class _LoadingAnimatedButtonState extends State<LoadingAnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(); // Auto-repeat
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(widget.borderRadius),
      splashColor: widget.color.withOpacity(0.2),
      child: CustomPaint(
        painter: LoadingPainter(
          animation: _animationController,
          color: widget.color,
          borderColor: widget.borderColor,
          borderRadius: widget.borderRadius,
          borderWidth: widget.borderWidth,
        ),
        child: Container(
          // decoration: BoxDecoration(
          //   color: Color(0xffef2b39)
          // ),
          width: widget.width,
          height: widget.height,
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class LoadingPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;
  final double borderRadius;
  final Color borderColor;
  final double borderWidth;

  LoadingPainter({
    required this.animation,
    required this.color,
    required this.borderColor,
    required this.borderRadius,
    required this.borderWidth,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // Border Paint
    final borderPaint = Paint()
      ..color = borderColor
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke;

    // Animated Gradient Paint
    final gradientPaint = Paint()
      ..shader = SweepGradient(
        colors: [
          color.withOpacity(0.3),
          color,
          color.withOpacity(0.3),
        ],
        stops: const [0.0, 0.5, 1.0],
        startAngle: 0.0,
        endAngle: math.pi * 2,
        transform: GradientRotation(animation.value * 2 * math.pi),
      ).createShader(rect);

    // Draw Border
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.deflate(borderWidth / 2), Radius.circular(borderRadius)),
      borderPaint,
    );

    // Draw Animated Gradient Layer
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect.deflate(borderWidth / 2), Radius.circular(borderRadius)))
      ..addRRect(RRect.fromRectAndRadius(rect.deflate(borderWidth * 2.0), Radius.circular(borderRadius)))
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(path, gradientPaint);
  }

  @override
  bool shouldRepaint(covariant LoadingPainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.color != color ||
        oldDelegate.borderColor != borderColor;
  }
}
