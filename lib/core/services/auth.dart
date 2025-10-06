import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/presentation/pages/manager_page.dart';

class Auth extends StatelessWidget {
  const Auth({super.key});

  // buni orgniga shu logikani on generate route da qilinsa yaxshi
  // else if da internet yo'q bo'sa digan joyigayam page qilinsa yaxshi

  @override
  Widget build(BuildContext context) {
    final loginBox = Hive.box('profpack_makalatura_login');
    // check authentication user
    if (loginBox.isEmpty) {
      return const ManagerPage();
    } else {
      return const ManagerPage();
    }
  }
}
