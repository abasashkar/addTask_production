import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_palette.dart';
import '../../domain/entities/dashboard_entities.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/navigation_cubit.dart';
import '../widgets/creators_card.dart';
import '../widgets/hero_card.dart';
import '../widgets/info_panel.dart';
import '../widgets/performance_chart_card.dart';
import '../widgets/projects_card.dart';
import '../widgets/sidebar.dart';
import '../widgets/tabs/tab_views.dart';
import '../widgets/top_bar.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.scaffoldBottom,
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state.status == DashboardStatus.success && state.data != null) {
            return _DashboardView(data: state.data!);
          }
          if (state.status == DashboardStatus.failure) {
            return Center(child: Text(state.error ?? 'Something went wrong'));
          }
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        },
      ),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView({required this.data});

  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    final showSidebar = Responsive.showSidebar(context);
    final palette = context.palette;

    return Scaffold(
      backgroundColor: palette.scaffoldBottom,
      drawer: showSidebar
          ? null
          : Drawer(
              backgroundColor: palette.sidebar,
              child: Sidebar(profile: data.profile),
            ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [palette.scaffoldTop, palette.scaffoldBottom],
          ),
        ),
        child: SafeArea(
          child: Row(
            children: [
              if (showSidebar)
                Container(
                  decoration: BoxDecoration(
                    color: palette.sidebar,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0F000000),
                        blurRadius: 24,
                        offset: Offset(4, 0),
                      ),
                    ],
                  ),
                  child: Sidebar(profile: data.profile),
                ),
              Expanded(child: _MainContent(data: data)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MainContent extends StatelessWidget {
  const _MainContent({required this.data});

  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<NavigationCubit>().state;

    return Builder(
      builder: (context) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopBar(
                title: selected.label,
                subtitle: selected == NavItem.home
                    ? 'Welcome back, ${data.profile.name}'
                    : null,
                onMenuTap: () => Scaffold.of(context).openDrawer(),
              ),
              const SizedBox(height: 24),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.03),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: KeyedSubtree(
                  key: ValueKey(selected),
                  child: selected == NavItem.home
                      ? _HomeContent(data: data)
                      : _OtherContent(item: selected, data: data),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.data});

  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    final showRightPanel = Responsive.showRightPanel(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _CenterColumn(data: data)),
            if (showRightPanel) ...[
              const SizedBox(width: 24),
              InfoPanel(
                birthdays: data.birthdays,
                anniversaries: data.anniversaries,
              ),
            ],
          ],
        ),
        if (!showRightPanel) ...[
          const SizedBox(height: 24),
          InfoPanel(
            birthdays: data.birthdays,
            anniversaries: data.anniversaries,
            width: double.infinity,
          ),
        ],
      ],
    );
  }
}

class _OtherContent extends StatelessWidget {
  const _OtherContent({required this.item, required this.data});

  final NavItem item;
  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    return switch (item) {
      NavItem.employees => EmployeesView(creators: data.creators),
      NavItem.attendance => const AttendanceView(),
      NavItem.summary => SummaryView(performance: data.performance),
      NavItem.information => const InformationView(),
      NavItem.home => const SizedBox.shrink(),
    };
  }
}

class _CenterColumn extends StatelessWidget {
  const _CenterColumn({required this.data});

  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    final stackProjects = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HeroCard(),
        const SizedBox(height: 24),
        if (stackProjects)
          Column(
            children: [
              ProjectsCard(projects: data.projects),
              const SizedBox(height: 24),
              CreatorsCard(creators: data.creators),
            ],
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: ProjectsCard(projects: data.projects)),
              const SizedBox(width: 24),
              Expanded(child: CreatorsCard(creators: data.creators)),
            ],
          ),
        const SizedBox(height: 24),
        PerformanceChartCard(points: data.performance),
      ],
    );
  }
}
