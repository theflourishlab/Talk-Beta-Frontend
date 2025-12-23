import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class TimerWidget extends StatelessWidget {
  final int secondsRemaining;
  final int totalSeconds;

  const TimerWidget({
    super.key,
    required this.secondsRemaining,
    required this.totalSeconds,
  });

  @override
  Widget build(BuildContext context) {
    double progress = secondsRemaining / totalSeconds;

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 8,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ),
        Text(
          '$secondsRemaining',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}
