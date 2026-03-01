import 'package:equatable/equatable.dart';
import '../../domain/entities/{{name.snakeCase()}}_entity.dart';

abstract class {{name.pascalCase()}}State extends Equatable {
  const {{name.pascalCase()}}State();
  
  @override
  List<Object> get props => [];
}

class {{name.pascalCase()}}Initial extends {{name.pascalCase()}}State {}

class {{name.pascalCase()}}Loading extends {{name.pascalCase()}}State {}

class {{name.pascalCase()}}Loaded extends {{name.pascalCase()}}State {
  final {{name.pascalCase()}}Entity entity;

  const {{name.pascalCase()}}Loaded(this.entity);

  @override
  List<Object> get props => [entity];
}

class {{name.pascalCase()}}Error extends {{name.pascalCase()}}State {
  final String message;

  const {{name.pascalCase()}}Error(this.message);

  @override
  List<Object> get props => [message];
}
