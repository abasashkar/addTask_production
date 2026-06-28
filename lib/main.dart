import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/dashboard/data/datasources/dashboard_local_datasource.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/domain/repositories/dashboard_repository.dart';
import 'features/dashboard/domain/usecases/get_dashboard_data.dart';
import 'features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'features/dashboard/presentation/bloc/navigation_cubit.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';

void main() {
  runApp(const AdstacksApp());
}

class AdstacksApp extends StatelessWidget {
  const AdstacksApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Simple manual dependency injection (data -> domain -> presentation).
    final DashboardRepository repository = DashboardRepositoryImpl(
      const DashboardLocalDataSource(),
    );
    final getDashboardData = GetDashboardData(repository);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(
          create: (_) =>
              DashboardBloc(getDashboardData)..add(const DashboardStarted()),
        ),
        BlocProvider(create: (_) => NavigationCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'Adstacks Media Dashboard',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            home: const DashboardPage(),
          );
        },
      ),
    );
  }
}
