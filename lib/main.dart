import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'core/network/dio_client.dart';
import 'features/users/data/datasources/user_remote_data_source.dart';
import 'features/users/data/repositories/user_repository.dart';
import 'features/users/presentation/bloc/user_bloc.dart';
import 'features/users/presentation/pages/users_page.dart';

import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Simple Dependency Injection setup
  final dioClient = DioClient();
  final userRemoteDataSource = UserRemoteDataSourceImpl(dioClient: dioClient);
  final userRepository = UserRepository(remoteDataSource: userRemoteDataSource);

  runApp(MyApp(userRepository: userRepository));
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  final UserRepository userRepository;

  const MyApp({
    super.key,
    required this.userRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserBloc>(
          create: (_) => UserBloc(repository: userRepository),
        ),
      ],
      child: MaterialApp(
        title: 'Nexus',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const UsersPage(),
      ),
    );
  }
}
