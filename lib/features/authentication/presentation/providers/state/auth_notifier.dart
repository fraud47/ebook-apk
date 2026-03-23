
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../services/user_cache_service/domain/providers/user_cache_provider.dart';
import '../../../../../services/user_cache_service/domain/repositories/user_cache_repository.dart';
import '../../../../../shared/domain/models/user/user_model.dart';
import '../../../../../shared/exceptions/http_exception.dart';
import '../../../domain/providers/login_provider.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';



import 'package:flutter_riverpod/flutter_riverpod.dart';
// Assuming you are using fpdart or a similar package for the 'fold' logic

class AuthNotifier extends Notifier<AuthState> {
  AuthenticationRepository get _authRepo => ref.read(authRepositoryProvider);
  UserRepository get _userRepo => ref.read(userLocalRepositoryProvider);

  @override
  AuthState build() {
    return const AuthState.initial();
  }

  Future<void> loginUser(String username, String password) async {
    state = const AuthState.loading();

    final response = await _authRepo.loginUser(
      user: User(username: username, password: password),
    );

    // Maintain your clean fold logic to handle success/failure
    state = await response.fold(
          (failure) => AuthState.failure(failure),
          (user) async {
        final hasSavedUser = await _userRepo.saveUser(user: user);
        if (hasSavedUser) {
          return const AuthState.success();
        }
        return AuthState.failure(CacheFailureException());
      },
    );
  }
}

// Updated Provider Definition
final authStateNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);