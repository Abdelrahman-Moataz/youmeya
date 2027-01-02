import 'package:flutter/material.dart';

/// Back arrow that follows the reading direction: it points left in English
/// and right in Arabic, instead of always pointing the same way.
class BackArrowIcon extends StatelessWidget {
  const BackArrowIcon({super.key, this.size, this.color});

  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Icon(
      isRtl ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
      size: size,
      color: color,
    );
  }
}

/// Chevron that points the way the reader moves forward in the current
/// direction (right in English, left in Arabic).
class ForwardChevronIcon extends StatelessWidget {
  const ForwardChevronIcon({super.key, this.size, this.color});

  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Icon(
      isRtl ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
      size: size,
      color: color,
    );
  }
}
