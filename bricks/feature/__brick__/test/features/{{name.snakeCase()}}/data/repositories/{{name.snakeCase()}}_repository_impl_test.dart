import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/data/datasources/{{name.snakeCase()}}_remote_data_source.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/data/models/{{name.snakeCase()}}_model.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/data/repositories/{{name.snakeCase()}}_repository_impl.dart';

class Mock{{name.pascalCase()}}RemoteDataSource extends Mock implements {{name.pascalCase()}}RemoteDataSource {}

void main() {
  late {{name.pascalCase()}}RepositoryImpl repository;
  late Mock{{name.pascalCase()}}RemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = Mock{{name.pascalCase()}}RemoteDataSource();
    repository = {{name.pascalCase()}}RepositoryImpl(mockRemoteDataSource);
  });

  group('get{{name.pascalCase()}}', () {
    const tId = '1';
    const tModel = {{name.pascalCase()}}Model(id: tId);

    test('should return data when remote data source is successful', () async {
      // arrange
      when(() => mockRemoteDataSource.get{{name.pascalCase()}}(tId))
          .thenAnswer((_) async => tModel);
      
      // act
      final result = await repository.get{{name.pascalCase()}}(tId);
      
      // assert
      verify(() => mockRemoteDataSource.get{{name.pascalCase()}}(tId));
      expect(result, equals(tModel));
    });
  });
}
