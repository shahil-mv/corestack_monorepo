import '../../domain/entities/{{name.snakeCase()}}_entity.dart';
import '../../domain/repositories/{{name.snakeCase()}}_repository.dart';
import '../datasources/{{name.snakeCase()}}_remote_data_source.dart';

class {{name.pascalCase()}}RepositoryImpl implements {{name.pascalCase()}}Repository {
  final {{name.pascalCase()}}RemoteDataSource remoteDataSource;

  {{name.pascalCase()}}RepositoryImpl(this.remoteDataSource);

  @override
  Future<{{name.pascalCase()}}Entity> get{{name.pascalCase()}}(String id) async {
    return await remoteDataSource.get{{name.pascalCase()}}(id);
  }
}
