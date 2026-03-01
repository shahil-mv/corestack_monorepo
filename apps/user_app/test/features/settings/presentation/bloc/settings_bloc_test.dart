import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/features/settings/domain/entities/settings_entity.dart';
import 'package:user_app/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:user_app/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:user_app/features/settings/presentation/bloc/settings_event.dart';
import 'package:user_app/features/settings/presentation/bloc/settings_state.dart';

class MockGetSettingsUseCase extends Mock implements GetSettingsUseCase {}

void main() {
  late SettingsBloc bloc;
  late MockGetSettingsUseCase mockGetUseCase;

  setUp(() {
    mockGetUseCase = MockGetSettingsUseCase();
    bloc = SettingsBloc(getSettingsUseCase: mockGetUseCase);
  });

  const tId = '1';
  const tEntity = SettingsEntity(id: tId);

  test('initial state should be SettingsInitial', () {
    expect(bloc.state, equals(SettingsInitial()));
  });

  blocTest<SettingsBloc, SettingsState>(
    'should emit [Loading, Loaded] when data is gotten successfully',
    build: () {
      when(() => mockGetUseCase(tId)).thenAnswer((_) async => tEntity);
      return bloc;
    },
    act: (bloc) => bloc.add(const LoadSettingsEvent(tId)),
    expect: () => [SettingsLoading(), const SettingsLoaded(tEntity)],
    verify: (_) {
      verify(() => mockGetUseCase(tId)).called(1);
    },
  );

  blocTest<SettingsBloc, SettingsState>(
    'should emit [Loading, Error] when getting data fails',
    build: () {
      when(() => mockGetUseCase(tId)).thenThrow(Exception('Server Error'));
      return bloc;
    },
    act: (bloc) => bloc.add(const LoadSettingsEvent(tId)),
    expect: () => [
      SettingsLoading(),
      const SettingsError('Exception: Server Error'),
    ],
    verify: (_) {
      verify(() => mockGetUseCase(tId)).called(1);
    },
  );
}
