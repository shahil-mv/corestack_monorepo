import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}_entity.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/domain/usecases/get_{{name.snakeCase()}}_usecase.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/presentation/bloc/{{name.snakeCase()}}_bloc.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/presentation/bloc/{{name.snakeCase()}}_event.dart';
import 'package:{{project_name}}/features/{{name.snakeCase()}}/presentation/bloc/{{name.snakeCase()}}_state.dart';

class MockGet{{name.pascalCase()}}UseCase extends Mock implements Get{{name.pascalCase()}}UseCase {}

void main() {
  late {{name.pascalCase()}}Bloc bloc;
  late MockGet{{name.pascalCase()}}UseCase mockGetUseCase;

  setUp(() {
    mockGetUseCase = MockGet{{name.pascalCase()}}UseCase();
    bloc = {{name.pascalCase()}}Bloc(get{{name.pascalCase()}}UseCase: mockGetUseCase);
  });

  const tId = '1';
  const tEntity = {{name.pascalCase()}}Entity(id: tId);

  test('initial state should be {{name.pascalCase()}}Initial', () {
    expect(bloc.state, equals({{name.pascalCase()}}Initial()));
  });

  blocTest<{{name.pascalCase()}}Bloc, {{name.pascalCase()}}State>(
    'should emit [Loading, Loaded] when data is gotten successfully',
    build: () {
      when(() => mockGetUseCase(tId)).thenAnswer((_) async => tEntity);
      return bloc;
    },
    act: (bloc) => bloc.add(const Load{{name.pascalCase()}}Event(tId)),
    expect: () => [
      {{name.pascalCase()}}Loading(),
      const {{name.pascalCase()}}Loaded(tEntity),
    ],
    verify: (_) {
      verify(() => mockGetUseCase(tId)).called(1);
    },
  );

  blocTest<{{name.pascalCase()}}Bloc, {{name.pascalCase()}}State>(
    'should emit [Loading, Error] when getting data fails',
    build: () {
      when(() => mockGetUseCase(tId)).thenThrow(Exception('Server Error'));
      return bloc;
    },
    act: (bloc) => bloc.add(const Load{{name.pascalCase()}}Event(tId)),
    expect: () => [
      {{name.pascalCase()}}Loading(),
      const {{name.pascalCase()}}Error('Exception: Server Error'),
    ],
    verify: (_) {
      verify(() => mockGetUseCase(tId)).called(1);
    },
  );
}
