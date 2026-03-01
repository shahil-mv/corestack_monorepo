import 'package:flutter_test/flutter_test.dart';
import 'package:user_app/features/settings/data/models/settings_model.dart';
import 'package:user_app/features/settings/domain/entities/settings_entity.dart';

void main() {
  const tModel = SettingsModel(id: '1');

  test('should be a subclass of SettingsEntity', () async {
    expect(tModel, isA<SettingsEntity>());
  });

  group('fromJson', () {
    test('should return a valid _model when JSON is valid', () async {
      // arrange
      final Map<String, dynamic> jsonMap = {'id': '1'};

      // act
      final result = SettingsModel.fromJson(jsonMap);

      // assert
      expect(result, tModel);
    });
  });

  group('toJson', () {
    test('should return a JSON map containing the proper data', () async {
      // act
      final result = tModel.toJson();

      // assert
      final expectedMap = {'id': '1'};
      expect(result, expectedMap);
    });
  });
}
