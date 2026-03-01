import 'package:flutter_test/flutter_test.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/data/models/{{name.snakeCase()}}_model.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}_entity.dart';

void main() {
  const tModel = {{name.pascalCase()}}Model(id: '1');

  test('should be a subclass of {{name.pascalCase()}}Entity', () async {
    expect(tModel, isA<{{name.pascalCase()}}Entity>());
  });

  group('fromJson', () {
    test('should return a valid _model when JSON is valid', () async {
      // arrange
      final Map<String, dynamic> jsonMap = {'id': '1'};
      
      // act
      final result = {{name.pascalCase()}}Model.fromJson(jsonMap);
      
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
