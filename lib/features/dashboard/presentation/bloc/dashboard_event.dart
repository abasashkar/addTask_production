part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

/// Triggered once when the dashboard is first shown.
class DashboardStarted extends DashboardEvent {
  const DashboardStarted();
}
