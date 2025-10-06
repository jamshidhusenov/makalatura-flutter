import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:makalatura/core/services/version_checker/version_update_screen.dart';
import 'package:makalatura/features/account/presentation/pages/account_page.dart';
import 'package:makalatura/features/login/presentation/pages/login_page.dart';
import 'package:makalatura/features/otk/presentation/pages/otk_form_page.dart';
import 'package:makalatura/features/otk/presentation/pages/cassa_list_page.dart';
import 'package:makalatura/features/otk/presentation/pages/waste_paper_full_list_page.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/pages/receiving_home_page.dart';
import 'package:makalatura/features/splash/presentation/splash_home.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'initial',
      builder: (context, state) {
        final loginBox = Hive.box('profpack_makalatura_login');

        if (loginBox.isEmpty) {
          return const LoginPage();
        } else {
          return const OtkFormPage();
        }
      },
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashHome(),
    ),

    GoRoute(
      path: '/account',
      name: 'account',
      builder: (context, state) => const AccountPage(),
    ),

    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const OtkFormPage(),
    ),
    GoRoute(
      path: '/cassa',
      name: 'cassa',
      builder: (context, state) => const CassaListPage(),
    ),
    // GoRoute(
    //   path: '/waste-paper-full',
    //   name: 'waste-paper-full',
    //   builder: (context, state) => const WastePaperFullListPage(),
    // ),
    GoRoute(
      path: '/version_update',
      name: 'version_update',
      builder: (context, state) {
        final extra = state.extra as Map<String, String>?;
        return VersionUpdateScreen(
          currentVersion: extra?['currentVersion'] ?? 'Unknown',
          serverVersion: extra?['serverVersion'] ?? 'Unknown',
          message: extra?['message'] ?? '',
        );
      },
    ),

    GoRoute(
      path: '/ReceivingHomePage',
      name: 'ReceivingHomePage',
      builder: (context, state) => const ReceivingHomePage(),
    ),

    // GoRoute(
    //   path: '/no-internet',
    //   name: 'no-internet',
    //   builder: (context, state) => const NoInternetPage(),
    // ),

    // GoRoute(
    //   path: '/cameraPage/:docSeriesNumber/:birthDay/:isLocal',
    //   name: 'cameraPage',
    //   builder: (context, state) {
    //     final docSeriesNumber = state.pathParameters['docSeriesNumber'];
    //     final birthDay = state.pathParameters['birthDay'];
    //     final isLocal = state.pathParameters['isLocal'];
    //     return CameraPage(
    //       docSeriesNumber: docSeriesNumber!, birthDay: birthDay!, isLocal: isLocal!,);
    //   },
    // ),

    // GoRoute(
    //   path: '/detailsPage/:name/:title',
    //   name: 'detailsPage',
    //   builder: (context, state) {
    //     final name = state.pathParameters['name'];
    //     final label = state.pathParameters['title'];
    //     return DetailsPage(
    //       name: "Jamshid routes $name",
    //       title: label!,
    //     );
    //   },
    // ),
  ],
  errorBuilder: (context, state) =>
      const Scaffold(body: Center(child: Text("Error page not found"))),
);
