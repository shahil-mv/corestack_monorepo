import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:core_auth/core_auth.dart';
import 'package:core_ui/core_ui.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider<AuthBloc>(create: (context) => AuthBloc())],
      child: const AdminApp(),
    ),
  );
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.secondary),
        useMaterial3: true,
      ),
      home: const AdminAuthScreen(),
    );
  }
}

class AdminAuthScreen extends StatelessWidget {
  const AdminAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Login', style: AppTypography.h2)),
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
            return const Center(child: Text('Welcome Admin!'));
          }
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Admin Portal', style: AppTypography.h1),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: 'Sign In safely',
                  isLoading: state.status == AuthStatus.loading,
                  onPressed: () {
                    context.read<AuthBloc>().add(
                      const AuthLoginRequested(
                        email: 'admin@admin.com',
                        password: 'admin_password',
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
