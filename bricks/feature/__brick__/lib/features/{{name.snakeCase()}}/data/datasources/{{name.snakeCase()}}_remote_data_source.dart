import '../models/{{name.snakeCase()}}_model.dart';

abstract class {{name.pascalCase()}}RemoteDataSource {
  Future<{{name.pascalCase()}}Model> get{{name.pascalCase()}}(String id);
}

class {{name.pascalCase()}}RemoteDataSourceImpl implements {{name.pascalCase()}}RemoteDataSource {
  @override
  Future<{{name.pascalCase()}}Model> get{{name.pascalCase()}}(String id) async {
    // TODO: Implement remote API call
    return {{name.pascalCase()}}Model(id: id);
  }
}
