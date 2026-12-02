import 'package:flutter/material.dart';
import 'package:widgets/pages/auth/auth_pages.dart';
import 'package:widgets/widgets/templates/app_shell.dart';
import 'style/style.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appThemeController,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          themeMode: appThemeController.themeMode,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: AppColors.carbonProfundo,
            dialogTheme: DialogThemeData(
              backgroundColor: AppColors.carbon,
              surfaceTintColor: Colors.transparent,
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: AppColors.carbon,
              foregroundColor: AppColors.arena,
              surfaceTintColor: Colors.transparent,
            ),
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.azulMarca,
              brightness: Brightness.light,
              surface: AppColors.carbon,
            ),
            textTheme: ThemeData(brightness: Brightness.light).textTheme.apply(
              bodyColor: AppColors.arena,
              displayColor: AppColors.arena,
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: AppColors.carbonProfundo,
            dialogTheme: DialogThemeData(
              backgroundColor: AppColors.carbon,
              surfaceTintColor: Colors.transparent,
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: AppColors.carbon,
              foregroundColor: AppColors.arena,
              surfaceTintColor: Colors.transparent,
            ),
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.azulMarca,
              brightness: Brightness.dark,
              surface: AppColors.carbon,
            ),
            textTheme: ThemeData(brightness: Brightness.dark).textTheme.apply(
              bodyColor: AppColors.arena,
              displayColor: AppColors.arena,
            ),
          ),
          home: const IniciarSesionPage(),
          routes: {
            '/iniciar-sesion': (_) => const IniciarSesionPage(),
            '/crear-cuenta': (_) => const CrearCuentaPage(),
            '/app': (_) => const AppShell(),
          },
          builder: (context, child) => RepaintBoundary(
            key: claveCapturaTema,
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
