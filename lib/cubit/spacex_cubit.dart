import 'package:bloc/bloc.dart';
import '../services/spacex_api_service.dart';
import 'spacex_state.dart';

class SpaceXCubit extends Cubit<SpaceXState> {
  final SpaceXApiService apiService;

  SpaceXCubit({required this.apiService}) : super(SpaceXInitial());

  Future<void> loadLaunches() async {
    emit(SpaceXLoading());
    try {
      final launches = await apiService.getRecentLaunches();
      emit(SpaceXLoaded(launches: launches));
    } catch (e) {
      emit(SpaceXError(message: e.toString()));
    }
  }
}
