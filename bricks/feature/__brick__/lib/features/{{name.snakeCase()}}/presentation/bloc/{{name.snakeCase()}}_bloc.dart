import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_{{name.snakeCase()}}_usecase.dart';
import '{{name.snakeCase()}}_event.dart';
import '{{name.snakeCase()}}_state.dart';

class {{name.pascalCase()}}Bloc extends Bloc<{{name.pascalCase()}}Event, {{name.pascalCase()}}State> {
  final Get{{name.pascalCase()}}UseCase get{{name.pascalCase()}}UseCase;

  {{name.pascalCase()}}Bloc({required this.get{{name.pascalCase()}}UseCase}) : super({{name.pascalCase()}}Initial()) {
    on<Load{{name.pascalCase()}}Event>((event, emit) async {
      emit({{name.pascalCase()}}Loading());
      try {
        final result = await get{{name.pascalCase()}}UseCase(event.id);
        emit({{name.pascalCase()}}Loaded(result));
      } catch (e) {
        emit({{name.pascalCase()}}Error(e.toString()));
      }
    });
  }
}
