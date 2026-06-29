import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
  Text(
    title,
    style: Theme.of(context).textTheme.titleLarge,
  ),

  const Spacer(),

  if (trailing != null) ...[
    trailing!,
    const SizedBox(width: AppSpacing.sm),
  ],
],
    );
  }
}