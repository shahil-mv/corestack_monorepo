import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/features/settings/domain/entities/settings_entity.dart';
import 'package:user_app/features/settings/domain/repositories/settings_repository.dart';
import 'package:user_app/features/settings/domain/usecases/get_settings_usecase.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late GetSettingsUseCase usecase;
  late MockSettingsRepository mockRepository;

  setUp(() {
    mockRepository = MockSettingsRepository();
    usecase = GetSettingsUseCase(mockRepository);
  });

  const tId = '1';
  const tEntity = SettingsEntity(id: tId);

  test('should get settings from the repository', () async {
    // arrange
    when(
      () => mockRepository.getSettings(tId),
    ).thenAnswer((_) async => tEntity);

    // act
    final result = await usecase(tId);

    // assert
    expect(result, equals(tEntity));
    verify(() => mockRepository.getSettings(tId));
    verifyNoMoreInteractions(mockRepository);
  });
}
