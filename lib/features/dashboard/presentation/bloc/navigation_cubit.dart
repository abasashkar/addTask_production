import 'package:flutter_bloc/flutter_bloc.dart';

/// Sidebar destinations.
enum NavItem { home, employees, attendance, summary, information }

extension NavItemX on NavItem {
  String get label => switch (this) {
        NavItem.home => 'Home',
        NavItem.employees => 'Employees',
        NavItem.attendance => 'Attendance',
        NavItem.summary => 'Summary',
        NavItem.information => 'Information',
      };
}

/// Tracks the currently selected sidebar destination. A lightweight Cubit is
/// used here because the navigation state is trivial.
class NavigationCubit extends Cubit<NavItem> {
  NavigationCubit() : super(NavItem.home);

  void select(NavItem item) => emit(item);
}
