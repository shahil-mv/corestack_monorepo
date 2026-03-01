import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}_entity.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/domain/repositories/{{name.snakeCase()}}_repository.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/domain/usecases/get_{{name.snakeCase()}}_usecase.dart';

class Mock{{name.pascalCase()}}Repository extends Mock implements {{name.pascalCase()}}Repository {}

void main() {
  late Get{{name.pascalCase()}}UseCase usecase;
  late Mock{{name.pascalCase()}}Repository mockRepository;

  setUp(() {
    mockRepository = Mock{{name.pascalCase()}}Repository();
    usecase = Get{{name.pascalCase()}}UseCase(mockRepository);
  });

  const tId = '1';
  const tEntity = {{name.pascalCase()}}Entity(id: tId);

  test('should get {{name.snakeCase()}} from the repository', () async {
    // arrange
    when(() => mockRepository.get{{name.pascalCase()}}(tId))
        .thenAnswer((_) async => tEntity);
    
    // act
    final result = await usecase(tId);
    
    // assert
    expect(result, equals(tEntity));
    verify(() => mockRepository.get{{name.pascalCase()}}(tId));
    verifyNoMoreInteractions(mockRepository);
  });
}
