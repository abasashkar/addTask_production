import 'package:equatable/equatable.dart';

/// Logged-in user shown in the sidebar profile card.
class UserProfile extends Equatable {
  const UserProfile({
    required this.name,
    required this.role,
    required this.avatarUrl,
  });

  final String name;
  final String role;
  final String avatarUrl;

  @override
  List<Object?> get props => [name, role, avatarUrl];
}

/// A project listed in the "All Projects" card.
class Project extends Equatable {
  const Project({
    required this.title,
    required this.subtitle,
    required this.thumbnailUrl,
    required this.highlighted,
  });

  final String title;
  final String subtitle;
  final String thumbnailUrl;
  final bool highlighted;

  @override
  List<Object?> get props => [title, subtitle, thumbnailUrl, highlighted];
}

/// A creator listed in the "Top Creators" card.
class Creator extends Equatable {
  const Creator({
    required this.handle,
    required this.amount,
    required this.rating,
    required this.avatarUrl,
  });

  final String handle;
  final String amount;
  final String rating;
  final String avatarUrl;

  @override
  List<Object?> get props => [handle, amount, rating, avatarUrl];
}

/// A single point of the "Over All Performance" chart.
class PerformancePoint extends Equatable {
  const PerformancePoint({
    required this.year,
    required this.pending,
    required this.project,
  });

  final int year;
  final double pending;
  final double project;

  @override
  List<Object?> get props => [year, pending, project];
}

/// A person celebrating a birthday or work anniversary today.
class EventPerson extends Equatable {
  const EventPerson({required this.name, required this.avatarUrl});

  final String name;
  final String avatarUrl;

  @override
  List<Object?> get props => [name, avatarUrl];
}

/// Aggregated data required to render the whole dashboard.
class DashboardData extends Equatable {
  const DashboardData({
    required this.profile,
    required this.projects,
    required this.creators,
    required this.performance,
    required this.birthdays,
    required this.anniversaries,
  });

  final UserProfile profile;
  final List<Project> projects;
  final List<Creator> creators;
  final List<PerformancePoint> performance;
  final List<EventPerson> birthdays;
  final List<EventPerson> anniversaries;

  @override
  List<Object?> get props => [
        profile,
        projects,
        creators,
        performance,
        birthdays,
        anniversaries,
      ];
}
