import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/services/version_checker/version_checker_service.dart';
import 'package:makalatura/features/splash/bloc/splash_bloc.dart';
import 'package:makalatura/features/splash/presentation/splash_page.dart';

class SplashHome extends StatelessWidget {
  const SplashHome({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashBloc(
        versionChecker: VersionCheckerService(
          versionCheckUrl: '$baseUrl/api/v1/user/manager/app/version/$appId/',
          timeout: const Duration(seconds: 15),
          maxRetries: 3,
        ),
      )..add(const SplashEvent.checkVersion()),
      child: const SplashPage(),
    );
  }
}
