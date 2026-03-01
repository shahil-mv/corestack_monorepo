import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:user_app/features/settings/data/datasources/settings_remote_data_source.dart';
import 'package:user_app/features/settings/data/models/settings_model.dart';
import 'package:user_app/features/settings/data/repositories/settings_repository_impl.dart';

class MockSettingsRemoteDataSource extends Mock
    implements SettingsRemoteDataSource {}

void main() {
  late SettingsRepositoryImpl repository;
  late MockSettingsRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockSettingsRemoteDataSource();
    repository = SettingsRepositoryImpl(mockRemoteDataSource);
  });

  group('getSettings', () {
    const tId = '1';
    const tModel = SettingsModel(id: tId);

    test('should return data when remote data source is successful', () async {
      // arrange
      when(
        () => mockRemoteDataSource.getSettings(tId),
      ).thenAnswer((_) async => tModel);

      // act
      final result = await repository.getSettings(tId);

      // assert
      verify(() => mockRemoteDataSource.getSettings(tId));
      expect(result, equals(tModel));
    });
  });
}
