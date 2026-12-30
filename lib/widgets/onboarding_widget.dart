import 'package:flutter/material.dart';
import '../models/onboarding_data.dart';
import '../../utils/app_colors.dart';

class OnboardingWidget extends StatelessWidget {
  final OnboardingData data;
  final Widget logo;

  const OnboardingWidget({
    Key? key,
    required this.data,
    required this.logo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 40),
        logo,
        SizedBox(height: 24),
        Expanded(
          child: Image.asset(
            data.imageAsset,
            fit: BoxFit.contain,
            width: double.infinity,
          ),
        ),
        SizedBox(height: 24),
        _buildTitle(data.title),
        SizedBox(height: 12),
        Text(
          data.subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w400,
            fontFamily: 'Roboto',
          ),
          textDirection: TextDirection.rtl,
        ),
        SizedBox(height: 32),
      ],
    );
  }

  Widget _buildTitle(String title) {

    final RegExp exp = RegExp(r'\{(.*?)\}');
    final List<InlineSpan> spans = [];
    int start = 0;
    for (final match in exp.allMatches(title)) {
      if (match.start > start) {
        spans.add(TextSpan(
          text: title.substring(start, match.start),
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ));
      }
      spans.add(TextSpan(
        text: match.group(1),
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ));
      start = match.end;
    }
    if (start < title.length) {
      spans.add(TextSpan(
        text: title.substring(start),
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ));
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(children: spans),
      ),
    );
  }
}