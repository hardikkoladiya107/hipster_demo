import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hipster_demo/data/repositories/auth_repository.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _authRepository;

  LoginCubit(this._authRepository) : super(LoginState());

  Future<void>  onLoginRequested() async {
    try {
      await _authRepository.login(state.email, state.password);
    } catch (e) {
      // emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onLogoutRequested() async {
    await _authRepository.logout();
  }

  Future<void> _onCheckStatus() async {
    final isLoggedIn = await _authRepository.isLoggedIn();
    if (isLoggedIn) {
    } else {}
  }
}
