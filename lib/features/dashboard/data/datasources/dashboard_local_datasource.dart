import '../../domain/entities/dashboard_entities.dart';

/// Local (mock) data source. In a real app this would be a remote API call;
/// here it returns static sample data that mirrors the design.
class DashboardLocalDataSource {
  const DashboardLocalDataSource();

  static const _avatar =
      'https://i.pravatar.cc/150?img=';

  Future<DashboardData> fetch() async {
    // Simulate a small network delay so loading states are exercised.
    await Future<void>.delayed(const Duration(milliseconds: 350));

    return const DashboardData(
      profile: UserProfile(
        name: 'Pooja Mishra',
        role: 'Admin',
        avatarUrl: '${_avatar}47',
      ),
      projects: [
        Project(
          title: 'Technology Behind the Blockchain',
          subtitle: 'Decentralized',
          thumbnailUrl: '${_avatar}12',
          highlighted: true,
        ),
        Project(
          title: 'Technology Behind the Blockchain',
          subtitle: 'Decentralized',
          thumbnailUrl: '${_avatar}32',
          highlighted: false,
        ),
        Project(
          title: 'Technology Behind the Blockchain',
          subtitle: 'Decentralized',
          thumbnailUrl: '${_avatar}5',
          highlighted: false,
        ),
      ],
      creators: [
        Creator(
          handle: '@madelyn_t',
          amount: '4.6k',
          rating: '8.6',
          avatarUrl: '${_avatar}20',
        ),
        Creator(
          handle: '@madelyn_t',
          amount: '4.6k',
          rating: '8.6',
          avatarUrl: '${_avatar}33',
        ),
        Creator(
          handle: '@madelyn_t',
          amount: '4.6k',
          rating: '8.6',
          avatarUrl: '${_avatar}15',
        ),
        Creator(
          handle: '@madelyn_t',
          amount: '4.6k',
          rating: '8.6',
          avatarUrl: '${_avatar}8',
        ),
      ],
      performance: [
        PerformancePoint(year: 2015, pending: 2.4, project: 1.6),
        PerformancePoint(year: 2016, pending: 3.6, project: 2.8),
        PerformancePoint(year: 2017, pending: 2.9, project: 4.2),
        PerformancePoint(year: 2018, pending: 4.4, project: 3.1),
        PerformancePoint(year: 2019, pending: 3.2, project: 4.8),
        PerformancePoint(year: 2020, pending: 5.1, project: 3.6),
      ],
      birthdays: [
        EventPerson(name: 'Aarav', avatarUrl: '${_avatar}11'),
        EventPerson(name: 'Diya', avatarUrl: '${_avatar}45'),
      ],
      anniversaries: [
        EventPerson(name: 'Rohan', avatarUrl: '${_avatar}13'),
        EventPerson(name: 'Sara', avatarUrl: '${_avatar}25'),
        EventPerson(name: 'Kabir', avatarUrl: '${_avatar}51'),
      ],
    );
  }
}
