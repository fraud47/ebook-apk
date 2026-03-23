import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../routes/app_route.dart';
import '../providers/auth_providers.dart';
import '../providers/state/auth_state.dart';
import '../widgets/login_header.dart';
import '../widgets/login_text_field.dart';
import '../widgets/remember_me_checkbox.dart';
import '../widgets/forgot_password_link.dart';
import '../widgets/login_button.dart';
import '../widgets/or_divider.dart';
import '../widgets/google_sign_in_button.dart';
import '../widgets/create_account_link.dart';

@RoutePage()
class LoginScreen extends ConsumerStatefulWidget {
  static const routeName = '/loginScreen';
  const LoginScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController usernameController = TextEditingController(
    text: 'kminchelle',
  );
  final TextEditingController passwordController = TextEditingController(
    text: '0lelplR',
  );
  bool rememberMe = false;
  bool passwordVisible = false;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authStateNotifierProvider);
    ref.listen(authStateNotifierProvider.select((value) => value), ((
      previous,
      next,
    ) {
      if (next is Failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.exception.message.toString())),
        );
      } else if (next is Success) {
        AutoRouter.of(
          context,
        ).pushAndPopUntil(const DashboardRoute(), predicate: (_) => false);
      }
    }));
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 24.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const LoginHeader(),
                const SizedBox(height: 32),
                LoginTextField(
                  hintText: 'Enter your mail/phone number',
                  controller: usernameController,
                ),
                const SizedBox(height: 16),
                LoginTextField(
                  hintText: 'Enter your password',
                  controller: passwordController,
                  obscureText: !passwordVisible,
                  suffixIcon: IconButton(
                    icon: Icon(
                      passwordVisible ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () =>
                        setState(() => passwordVisible = !passwordVisible),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RememberMeCheckbox(
                      value: rememberMe,
                      onChanged: (val) =>
                          setState(() => rememberMe = val ?? false),
                    ),
                    ForgotPasswordLink(
                      onTap: () =>
                          context.router.push(const ForgotPasswordRoute()),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                state.maybeMap(
                  loading: (_) =>
                      const Center(child: CircularProgressIndicator()),
                  orElse: () => LoginButton(
                    onPressed: () {
                      // ref.read(authStateNotifierProvider.notifier).loginUser(
                      //   usernameController.text,
                      //   passwordController.text,
                      // );
                      context.router.push(const HomeRoute());
                    },
                  ),
                ),
                const SizedBox(height: 16),
                const OrDivider(),
                const SizedBox(height: 16),
                GoogleSignInButton(
                  onPressed: () {
                    /* TODO: Implement Google sign-in */
                  },
                ),
                const SizedBox(height: 24),
                CreateAccountLink(
                  onTap: () => context.router.push(const RegisterRoute()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
