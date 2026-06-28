import 'package:flutter/material.dart';

import '../../domain/entities/dashboard_entities.dart';
import 'calendar_card.dart';
import 'event_card.dart';

/// The right-hand dark panel: calendar + today's birthdays + anniversaries.
class InfoPanel extends StatelessWidget {
  const InfoPanel({
    super.key,
    required this.birthdays,
    required this.anniversaries,
    this.width = 300,
  });

  final List<EventPerson> birthdays;
  final List<EventPerson> anniversaries;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        children: [
          const CalendarCard(),
          const SizedBox(height: 18),
          EventCard(
            title: 'Today Birthday',
            icon: Icons.cake_outlined,
            people: birthdays,
            actionLabel: 'Birthday Wishing',
          ),
          const SizedBox(height: 18),
          EventCard(
            title: 'Anniversary',
            icon: Icons.card_giftcard_outlined,
            people: anniversaries,
            actionLabel: 'Anniversary Wishing',
          ),
        ],
      ),
    );
  }
}
