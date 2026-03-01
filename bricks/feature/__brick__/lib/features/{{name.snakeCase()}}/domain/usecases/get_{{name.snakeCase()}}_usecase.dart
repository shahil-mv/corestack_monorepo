import '../entities/{{name.snakeCase()}}_entity.dart';
import '../repositories/{{name.snakeCase()}}_repository.dart';

class Get{{name.pascalCase()}}UseCase {
  final {{name.pascalCase()}}Repository repository;

  Get{{name.pascalCase()}}UseCase(this.repository);

  Future<{{name.pascalCase()}}Entity> call(String id) async {
    return await repository.get{{name.pascalCase()}}(id);
  }
}
