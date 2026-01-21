import 'package:bandobast_providers/app/themes/app_colors.dart';
import 'package:bandobast_providers/app/themes/app_styles.dart';
import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Bandobast",
          textAlign: TextAlign.center,
          style: AppStyles.headLineSmallBold.copyWith(
              color: AppColors.seaGreen,
              fontWeight: FontWeight.w900,
              height: 1.2),
        ),
        Text("Providers", style: AppStyles.labelLarge.copyWith(height: 0.8)),
      ],
    );
  }
}
