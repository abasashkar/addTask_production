import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/dashboard_entities.dart';
import '../../domain/usecases/get_dashboard_data.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this._getDashboardData) : super(const DashboardState()) {
    on<DashboardStarted>(_onStarted);
  }

  final GetDashboardData _getDashboardData;

  Future<void> _onStarted(
    DashboardStarted event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading));
    try {
      final data = await _getDashboardData();
      emit(state.copyWith(status: DashboardStatus.success, data: data));
    } catch (e) {
      emit(
        state.copyWith(status: DashboardStatus.failure, error: e.toString()),
      );
    }
  }
}
