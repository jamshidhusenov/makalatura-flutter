import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/core/ui/dialog_utils.dart';
import 'package:makalatura/features/login/domain/use_cases/login_user_use_case.dart';
import 'package:makalatura/features/login/presentation/manager/login_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  late final LoginBloc _loginBloc;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _loginBloc = LoginBloc(loginUserUseCase: locator<LoginUserUseCase>());
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    _loginBloc.close();
    super.dispose();
  }

  // Helper method to build section headers like in OtkFormPage
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: CupertinoColors.systemGrey,
        ),
      ),
    );
  }

  // Helper method to build text fields like in OtkFormPage
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    bool obscureText = false,
    String? Function(String?)? validator,
    Widget? prefixIcon,
  }) {
    final bool isPassword = obscureText;
    return Container(
      height: 45.h,
      decoration: BoxDecoration(
        color: CupertinoColors.systemGroupedBackground,
        borderRadius: BorderRadius.circular(8.r),
      ),
      alignment: Alignment.center,
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? _obscurePassword : false,
        textAlign: TextAlign.start,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: hintText,
          border: InputBorder.none,
          prefixIcon: prefixIcon,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 12.h,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? CupertinoIcons.eye_slash_fill
                        : CupertinoIcons.eye_fill,
                    color: CupertinoColors.systemGrey,
                    size: 20.r,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                )
              : null,
          hintStyle: TextStyle(
            fontSize: 14.sp,
            color: CupertinoColors.systemGrey,
          ),
        ),
        validator:
            validator ??
            (value) {
              if (value == null || value.isEmpty) {
                return 'Bu maydon bo\'sh bo\'lmasligi kerak';
              }
              return null;
            },
      ),
    );
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      DialogUtils.showLoading(message: 'Kirish amalga oshirilmoqda...');

      _loginBloc.add(
        LoginButtonPressed(
          phoneNumber: usernameController.text,
          password: passwordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: CupertinoColors.systemGroupedBackground,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: CupertinoColors.systemGroupedBackground,
          title: Image(
            image: const AssetImage("assets/image/profpack_logo.png"),
            width: 180.w,
          ),
        ),
        body: SafeArea(
          child: BlocProvider(
            create: (context) => _loginBloc,
            child: Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.3,
                child: BlocConsumer<LoginBloc, LoginState>(
                  listener: (context, state) {
                    if (state is LoginSuccess) {
                      DialogUtils.dismissLoading();
                      DialogUtils.showSuccessToast('Muvaffaqiyatli kirildi');
                      context.goNamed("home");
                    } else if (state is LoginFailure) {
                      DialogUtils.dismissLoading();
                      DialogUtils.showErrorToast('Xatolik: ${state.error}');
                    }
                  },
                  builder: (context, state) {
                    if (state is LoginLoading) {
                      return const Center(child: CupertinoActivityIndicator());
                    }

                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 40.w,
                        vertical: 40.h,
                      ),
                      margin: EdgeInsets.only(right: 80.w),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Admin panelga kirish',
                              style: TextStyle(
                                fontSize: 26.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xff12237f),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              'Tizimga kirish uchun ma\'lumotlaringizni kiriting',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 40.h),

                            _buildSectionHeader('Login'),
                            _buildTextField(
                              controller: usernameController,
                              hintText: 'Loginni kiriting',
                              prefixIcon: Icon(
                                CupertinoIcons.person,
                                color: CupertinoColors.systemGrey,
                                size: 20.r,
                              ),
                            ),
                            SizedBox(height: 24.h),

                            // Password field
                            _buildSectionHeader('Parol'),
                            _buildTextField(
                              controller: passwordController,
                              hintText: 'Parolni kiriting',
                              obscureText: true,
                              prefixIcon: Icon(
                                CupertinoIcons.lock,
                                color: CupertinoColors.systemGrey,
                                size: 20.r,
                              ),
                            ),
                            SizedBox(height: 40.h),

                            // Login button
                            Container(
                              width: double.infinity,
                              height: 50.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: CupertinoColors.activeBlue
                                        .withOpacity(0.3),
                                    offset: const Offset(0, 4),
                                    blurRadius: 12,
                                  ),
                                ],
                              ),
                              child: CupertinoButton(
                                padding: EdgeInsets.zero,
                                color: const Color(0xff12237f),
                                borderRadius: BorderRadius.circular(8.r),
                                onPressed: _login,
                                child: Text(
                                  'Kirish',
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
