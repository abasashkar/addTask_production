import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';

/// Dark calendar panel ("GENERAL 10:00 AM TO 7:00 PM").
class CalendarCard extends StatelessWidget {
  const CalendarCard({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.darkPanel,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'GENERAL',
            style: TextStyle(
              color: AppColors.textOnDark,
              fontWeight: FontWeight.w700,
              fontSize: 13,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '10:00 AM TO 7:00 PM',
            style: TextStyle(
              color: AppColors.textOnDarkMuted,
              fontSize: 11,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          _MonthHeader(month: now),
          const SizedBox(height: 12),
          _MonthGrid(month: now),
        ],
      ),
    );
  }
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.month});

  final DateTime month;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.chevron_left,
            color: AppColors.textOnDarkMuted, size: 20),
        Text(
          DateFormat('MMMM yyyy').format(month),
          style: const TextStyle(
            color: AppColors.textOnDark,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        const Icon(Icons.chevron_right,
            color: AppColors.textOnDarkMuted, size: 20),
      ],
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({required this.month});

  final DateTime month;

  @override
  Widget build(BuildContext context) {
    const weekdays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];
    final first = DateTime(month.year, month.month, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final leadingBlanks = first.weekday % 7; // make Sunday the first column

    final cells = <Widget>[];
    for (final d in weekdays) {
      cells.add(_Cell(label: d, isHeader: true));
    }
    for (var i = 0; i < leadingBlanks; i++) {
      cells.add(const SizedBox());
    }
    for (var day = 1; day <= daysInMonth; day++) {
      cells.add(_Cell(label: '$day', isToday: day == month.day));
    }

    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.1,
      children: cells,
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.label, this.isHeader = false, this.isToday = false});

  final String label;
  final bool isHeader;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 26,
        height: 26,
        alignment: Alignment.center,
        decoration: isToday
            ? const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              )
            : null,
        child: Text(
          label,
          style: TextStyle(
            fontSize: isHeader ? 10.5 : 11.5,
            fontWeight: isHeader || isToday ? FontWeight.w600 : FontWeight.w400,
            color: isHeader
                ? AppColors.textOnDarkMuted
                : (isToday ? Colors.white : AppColors.textOnDark),
          ),
        ),
      ),
    );
  }
}
