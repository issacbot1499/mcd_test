import 'package:flutter/material.dart';
import 'package:mcd_test/models/bot_model.dart';

import '../../../constants/app_colors.dart';

class ItemBot extends StatelessWidget {
  const ItemBot({required this.bot, super.key});

  final BotModel bot;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(
              'Bot #${bot.id}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              bot.status.name,
              style: TextStyle(
                fontSize: 14,
                color: bot.status == BotStatus.idle
                    ? AppColors.greenColor
                    : AppColors.primaryColor,
              ),
            ),
            const SizedBox(width: 16),
            bot.remainingSeconds != null
                ? Row(
                    children: [
                      const Icon(
                        Icons.timer_outlined,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text('${bot.remainingSeconds}s'),
                    ],
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ],
    );
  }
}
