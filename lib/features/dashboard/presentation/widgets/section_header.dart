import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';

/// Title row with an optional trailing "see all" affordance.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: palette.textPrimary,
          ),
        ),
        trailing ??
            Icon(
              Icons.more_horiz,
              size: 18,
              color: palette.textSecondary,
            ),
      ],
    );
  }
}
