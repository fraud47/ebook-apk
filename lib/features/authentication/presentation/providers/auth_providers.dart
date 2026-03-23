
import 'package:chipper/features/authentication/presentation/providers/state/auth_notifier.dart';
import 'package:chipper/features/authentication/presentation/providers/state/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_notifier/state_notifier.dart';

import '../../../../services/user_cache_service/domain/repositories/user_cache_repository.dart';
import '../../../../shared/domain/models/user/user_model.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../../domain/repositories/auth_repository.dart';

final authStateNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);




