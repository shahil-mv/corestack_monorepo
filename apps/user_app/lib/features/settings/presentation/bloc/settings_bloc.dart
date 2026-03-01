import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_settings_usecase.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final GetSettingsUseCase getSettingsUseCase;

  SettingsBloc({required this.getSettingsUseCase}) : super(SettingsInitial()) {
    on<LoadSettingsEvent>((event, emit) async {
      emit(SettingsLoading());
      try {
        final result = await getSettingsUseCase(event.id);
        emit(SettingsLoaded(result));
      } catch (e) {
        emit(SettingsError(e.toString()));
      }
    });
  }
}
