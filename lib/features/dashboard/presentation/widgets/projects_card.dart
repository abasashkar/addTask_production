import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_palette.dart';
import '../../domain/entities/dashboard_entities.dart';
import 'app_card.dart';
import 'section_header.dart';

class ProjectsCard extends StatelessWidget {
  const ProjectsCard({super.key, required this.projects});

  final List<Project> projects;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'All Projects'),
          const SizedBox(height: 8),
          for (final project in projects) ...[
            _ProjectTile(project: project),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final highlighted = project.highlighted;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.accentPink : palette.surfaceSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              project.thumbnailUrl,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                width: 40,
                height: 40,
                color: palette.primarySoft,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: highlighted ? Colors.white : palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  project.subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: highlighted
                        ? Colors.white.withValues(alpha: 0.85)
                        : palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.more_horiz,
            size: 18,
            color: highlighted ? Colors.white : palette.textSecondary,
          ),
        ],
      ),
    );
  }
}
