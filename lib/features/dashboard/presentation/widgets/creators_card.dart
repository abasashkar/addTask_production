import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_palette.dart';
import '../../domain/entities/dashboard_entities.dart';
import 'app_card.dart';
import 'section_header.dart';

class CreatorsCard extends StatelessWidget {
  const CreatorsCard({super.key, required this.creators});

  final List<Creator> creators;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Top Creators'),
          const SizedBox(height: 12),
          const _ColumnLabels(),
          const SizedBox(height: 6),
          for (final creator in creators) _CreatorRow(creator: creator),
        ],
      ),
    );
  }
}

class _ColumnLabels extends StatelessWidget {
  const _ColumnLabels();

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 10.5,
      color: context.palette.textSecondary,
      fontWeight: FontWeight.w500,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Expanded(flex: 4, child: Text('Name', style: style)),
          Expanded(flex: 2, child: Text('Artworks', style: style)),
          Expanded(
            flex: 2,
            child: Text('Rating', style: style, textAlign: TextAlign.end),
          ),
        ],
      ),
    );
  }
}

class _CreatorRow extends StatelessWidget {
  const _CreatorRow({required this.creator});

  final Creator creator;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: palette.primarySoft,
                  backgroundImage: NetworkImage(creator.avatarUrl),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    creator.handle,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: palette.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              creator.amount,
              style: TextStyle(
                fontSize: 12.5,
                color: palette.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: palette.primarySoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  creator.rating,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
