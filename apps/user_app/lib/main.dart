import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:core_auth/core_auth.dart';
import 'package:core_ui/core_ui.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider<AuthBloc>(create: (context) => AuthBloc())],
      child: const UserApp(),
    ),
  );
}

class UserApp extends StatelessWidget {
  const UserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Customer App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      home: const AuthScreen(),
    );
  }
}

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Customer Login', style: AppTypography.h2)),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? 'Error')),
            );
          }
        },
        builder: (context, state) {
          if (state.status == AuthStatus.authenticated) {
            return const Center(child: Text('Welcome Customer!'));
          }
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Customer Portal', style: AppTypography.h1),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: 'Login',
                  isLoading: state.status == AuthStatus.loading,
                  onPressed: () {
                    context.read<AuthBloc>().add(
                      const AuthLoginRequested(
                        email: 'user@user.com',
                        password: 'password',
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
