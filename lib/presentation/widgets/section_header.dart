import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.onShowAll});

  final String title;
  final VoidCallback? onShowAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: SizedBox(
        height: 26,
        child: Row(
          children: [
            Expanded(child: Text(title, style: ts(20, weight: 700))),
            if (onShowAll != null)
              InkWell(
                onTap: onShowAll,
                child: Text(
                  'Show all',
                  style: ts(
                    13,
                    weight: 500,
                    color: const Color(0xFF9B9B9B),
                    ls: -0.13,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
