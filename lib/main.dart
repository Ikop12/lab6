import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/spacex_cubit.dart';
import 'screens/home_screen.dart';
import 'services/spacex_api_service.dart';

void main() {
  runApp(const SpaceXApp());
}

class SpaceXApp extends StatelessWidget {
  const SpaceXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceX Launches',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
        // Упрощенная версия без cardTheme
        cardColor: Colors.white,
      ),
      home: BlocProvider(
        create: (context) => SpaceXCubit(apiService: SpaceXApiService()),
        child: const HomeScreen(),
      ),
    );
  }
}
