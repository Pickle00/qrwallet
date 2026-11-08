import 'package:flutter/widgets.dart';
import 'package:qrwallet/core/theme/app_radii.dart';
import 'package:qrwallet/core/theme/app_sizes.dart';

/// Four rounded L-shaped brackets framing the scanner.
class ViewfinderCorners extends StatelessWidget {
  const ViewfinderCorners({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size.square(AppSizes.viewfinder),
      painter: _CornersPainter(color: color),
    );
  }
}

class _CornersPainter extends CustomPainter {
  const _CornersPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = AppSizes.viewfinderStroke;
    const inset = stroke / 2;
    const arm = AppSizes.viewfinderCorner;
    const radius = AppRadii.r22 - inset;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final corner = Path()
      ..moveTo(inset, arm)
      ..lineTo(inset, radius + inset)
      ..arcToPoint(
        const Offset(radius + inset, inset),
        radius: const Radius.circular(radius),
      )
      ..lineTo(arm, inset);

    for (final (x, y) in const [
      (0.0, 0.0),
      (1.0, 0.0),
      (0.0, 1.0),
      (1.0, 1.0),
    ]) {
      canvas
        ..save()
        ..translate(x * size.width, y * size.height)
        ..scale(x == 1 ? -1 : 1, y == 1 ? -1 : 1)
        ..drawPath(corner, paint)
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_CornersPainter oldDelegate) => oldDelegate.color != color;
}
