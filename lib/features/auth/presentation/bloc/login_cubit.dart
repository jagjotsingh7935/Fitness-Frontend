import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/usecases/login_with_email_password_usecase.dart';

enum LoginStatus { idle, submitting, success, failure }

class LoginState {
  const LoginState({
    required this.status,
    required this.obscurePassword,
    this.errorMessage,
  });

  final LoginStatus status;
  final bool obscurePassword;
  final String? errorMessage;

  // When [updateErrorMessage] is true, [errorMessage] replaces the stored value (including null).
  LoginState copyWith({
    LoginStatus? status,
    bool? obscurePassword,
    bool updateErrorMessage = false,
    String? errorMessage,
  }) {
    return LoginState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      errorMessage: updateErrorMessage ? errorMessage : this.errorMessage,
    );
  }

  static const initial = LoginState(
    status: LoginStatus.idle,
    obscurePassword: true,
  );
}

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required LoginWithEmailPasswordUseCase loginUseCase})
    : _loginUseCase = loginUseCase,
      super(LoginState.initial);

  final LoginWithEmailPasswordUseCase _loginUseCase;

  void togglePasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  /// Calls the password login API; on success, tokens are stored via the repository.
  Future<void> submit({required String email, required String password}) async {
    emit(
      state.copyWith(
        status: LoginStatus.submitting,
        updateErrorMessage: true,
        errorMessage: null,
      ),
    );

    final result = await _loginUseCase(
      email: email,
      password: password,
    );

    switch (result) {
      case Success():
        emit(
          state.copyWith(
            status: LoginStatus.success,
            updateErrorMessage: true,
            errorMessage: null,
          ),
        );
      case Failed(:final failure):
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            updateErrorMessage: true,
            errorMessage: failure.message,
          ),
        );
    }
  }
}
