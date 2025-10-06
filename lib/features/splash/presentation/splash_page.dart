import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:makalatura/features/splash/bloc/splash_bloc.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          state.whenOrNull(
            success: () async {
              await Future.delayed(const Duration(seconds: 2));
              if (context.mounted) {
                context.go('/home');
              }
            },
            updateRequired: (message) {
              if (context.mounted) {
                context.go(
                  '/version_update',
                  extra: {
                    'currentVersion': 'Current',
                    'serverVersion': 'Server',
                    'message': message,
                  },
                );
              }
            },
            error: (message) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(message)));
            },
          );
        },
        child: Container(
          decoration: const BoxDecoration(color: Colors.white),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/image/xolodilnik_logo.svg',
                  width: MediaQuery.of(context).size.width - 40,
                ),
                const SizedBox(height: 30),
                BlocBuilder<SplashBloc, SplashState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      loading: () => const CircularProgressIndicator(),
                      orElse: () => const SizedBox(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
