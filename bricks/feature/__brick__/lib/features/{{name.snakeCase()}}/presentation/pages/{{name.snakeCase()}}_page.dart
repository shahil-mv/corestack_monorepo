import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/{{name.snakeCase()}}_bloc.dart';
import '../bloc/{{name.snakeCase()}}_event.dart';
import '../bloc/{{name.snakeCase()}}_state.dart';

class {{name.pascalCase()}}Page extends StatelessWidget {
  const {{name.pascalCase()}}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('{{name.titleCase()}}')),
      body: BlocBuilder<{{name.pascalCase()}}Bloc, {{name.pascalCase()}}State>(
        builder: (context, state) {
          if (state is {{name.pascalCase()}}Loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is {{name.pascalCase()}}Loaded) {
            return Center(child: Text('Loaded Data: ${state.entity.id}'));
          } else if (state is {{name.pascalCase()}}Error) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<{{name.pascalCase()}}Bloc>().add(Load{{name.pascalCase()}}Event('1'));
              },
              child: const Text('Load {{name.titleCase()}}'),
            ),
          );
        },
      ),
    );
  }
}
