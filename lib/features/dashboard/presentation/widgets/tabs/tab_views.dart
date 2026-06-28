import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_palette.dart';
import '../../../domain/entities/dashboard_entities.dart';
import '../app_card.dart';
import '../section_header.dart';
import 'stat_card.dart';

/// ----------------------------------------------------------------------------
/// Employees
/// ----------------------------------------------------------------------------
class EmployeesView extends StatelessWidget {
  const EmployeesView({super.key, required this.creators});

  /// Reuses the creator avatars as sample team members.
  final List<Creator> creators;

  static const _roles = [
    ('Flutter Developer', 'Engineering'),
    ('UI/UX Designer', 'Design'),
    ('Project Manager', 'Operations'),
    ('QA Engineer', 'Engineering'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatGrid(
          items: const [
            StatData(
              icon: Icons.groups_outlined,
              label: 'Total Employees',
              value: '48',
              accent: AppColors.primary,
              trend: '+4',
            ),
            StatData(
              icon: Icons.how_to_reg_outlined,
              label: 'Present Today',
              value: '42',
              accent: Color(0xFF22C55E),
            ),
            StatData(
              icon: Icons.beach_access_outlined,
              label: 'On Leave',
              value: '6',
              accent: AppColors.accentPink,
            ),
            StatData(
              icon: Icons.person_add_alt_1_outlined,
              label: 'New Hires',
              value: '3',
              accent: AppColors.accentBlue,
              trend: 'This month',
            ),
          ],
        ),
        const SizedBox(height: 24),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Team Members'),
              const SizedBox(height: 8),
              for (var i = 0; i < creators.length; i++)
                _EmployeeRow(
                  creator: creators[i],
                  role: _roles[i % _roles.length],
                  online: i.isEven,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EmployeeRow extends StatelessWidget {
  const _EmployeeRow({
    required this.creator,
    required this.role,
    required this.online,
  });

  final Creator creator;
  final (String, String) role;
  final bool online;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: palette.primarySoft,
            backgroundImage: NetworkImage(creator.avatarUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  creator.handle.replaceAll('@', '').replaceAll('_', ' '),
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary,
                  ),
                ),
                Text(
                  role.$1,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          _Chip(label: role.$2, color: AppColors.primary),
          const SizedBox(width: 10),
          _StatusDot(online: online),
        ],
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.online});

  final bool online;

  @override
  Widget build(BuildContext context) {
    final color = online ? const Color(0xFF22C55E) : context.palette.textSecondary;
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          online ? 'Active' : 'Away',
          style: TextStyle(fontSize: 11, color: color),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

/// ----------------------------------------------------------------------------
/// Attendance
/// ----------------------------------------------------------------------------
class AttendanceView extends StatelessWidget {
  const AttendanceView({super.key});

  static const _week = [
    ('Mon', 44.0),
    ('Tue', 46.0),
    ('Wed', 41.0),
    ('Thu', 45.0),
    ('Fri', 43.0),
    ('Sat', 28.0),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatGrid(
          items: const [
            StatData(
              icon: Icons.check_circle_outline,
              label: 'Present Rate',
              value: '92%',
              accent: Color(0xFF22C55E),
              trend: '+3%',
            ),
            StatData(
              icon: Icons.login_outlined,
              label: 'Avg Check-in',
              value: '9:48',
              accent: AppColors.primary,
            ),
            StatData(
              icon: Icons.timelapse_outlined,
              label: 'Late Arrivals',
              value: '4',
              accent: AppColors.accentPink,
            ),
            StatData(
              icon: Icons.event_busy_outlined,
              label: 'Absent',
              value: '2',
              accent: AppColors.accentBlue,
            ),
          ],
        ),
        const SizedBox(height: 24),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Weekly Attendance'),
              const SizedBox(height: 24),
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    maxY: 50,
                    alignment: BarChartAlignment.spaceAround,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 10,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: palette.divider,
                        strokeWidth: 1,
                        dashArray: [6, 6],
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 10,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) => Text(
                            value.toInt().toString(),
                            style: TextStyle(
                              fontSize: 10,
                              color: palette.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) {
                            final i = value.toInt();
                            if (i < 0 || i >= _week.length) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                _week[i].$1,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: palette.textSecondary,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barGroups: [
                      for (var i = 0; i < _week.length; i++)
                        BarChartGroupData(
                          x: i,
                          barRods: [
                            BarChartRodData(
                              toY: _week[i].$2,
                              width: 18,
                              borderRadius: BorderRadius.circular(6),
                              gradient: const LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: AppColors.heroGradient,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// ----------------------------------------------------------------------------
/// Summary
/// ----------------------------------------------------------------------------
class SummaryView extends StatelessWidget {
  const SummaryView({super.key, required this.performance});

  final List<PerformancePoint> performance;

  static const _targets = [
    ('Project Delivery', 0.82, AppColors.primary),
    ('Client Satisfaction', 0.94, Color(0xFF22C55E)),
    ('Revenue Target', 0.68, AppColors.accentPink),
    ('Team Productivity', 0.76, AppColors.accentBlue),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatGrid(
          items: const [
            StatData(
              icon: Icons.work_outline,
              label: 'Active Projects',
              value: '12',
              accent: AppColors.primary,
            ),
            StatData(
              icon: Icons.task_alt_outlined,
              label: 'Completed',
              value: '34',
              accent: Color(0xFF22C55E),
              trend: '+8',
            ),
            StatData(
              icon: Icons.payments_outlined,
              label: 'Revenue',
              value: r'$84.2k',
              accent: AppColors.accentPink,
              trend: '+12%',
            ),
            StatData(
              icon: Icons.trending_up,
              label: 'Tasks Done',
              value: '76%',
              accent: AppColors.accentBlue,
            ),
          ],
        ),
        const SizedBox(height: 24),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Monthly Targets'),
              const SizedBox(height: 16),
              for (final t in _targets) _TargetBar(label: t.$1, value: t.$2, color: t.$3),
            ],
          ),
        ),
      ],
    );
  }
}

class _TargetBar extends StatelessWidget {
  const _TargetBar({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: palette.textPrimary,
                ),
              ),
              Text(
                '${(value * 100).round()}%',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 8,
              backgroundColor: palette.surfaceSoft,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}

/// ----------------------------------------------------------------------------
/// Information
/// ----------------------------------------------------------------------------
class InformationView extends StatelessWidget {
  const InformationView({super.key});

  static const _info = [
    (Icons.business_outlined, 'Company', 'Adstacks Media Pvt. Ltd.'),
    (Icons.location_on_outlined, 'Address', 'Sector 63, Noida, Uttar Pradesh'),
    (Icons.email_outlined, 'Email', 'hr@adstacks.in'),
    (Icons.phone_outlined, 'Phone', '+91 120 456 7890'),
    (Icons.schedule_outlined, 'Working Hours', '10:00 AM – 7:00 PM'),
    (Icons.language_outlined, 'Website', 'www.adstacks.in'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'About'),
              const SizedBox(height: 12),
              Text(
                'Adstacks Media is a performance-driven digital marketing and '
                'technology company. This dashboard helps the team track '
                'projects, attendance and team activity in one place.',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color: palette.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Company Details'),
              const SizedBox(height: 8),
              for (final row in _info)
                _InfoRow(icon: row.$1, label: row.$2, value: row.$3),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: palette.primarySoft,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: palette.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
