import 'package:flutter_bloc/flutter_bloc.dart';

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

  LoginState copyWith({
    LoginStatus? status,
    bool? obscurePassword,
    String? errorMessage,
  }) {
    return LoginState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      errorMessage: errorMessage,
    );
  }

  static const initial = LoginState(
    status: LoginStatus.idle,
    obscurePassword: true,
  );
}

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginState.initial);

  void togglePasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  Future<void> submit({required String email, required String password}) async {
    emit(state.copyWith(status: LoginStatus.submitting, errorMessage: null));

    // Placeholder auth implementation. Replace with real auth integration
    // without changing UI/flow.
    await Future<void>.delayed(const Duration(milliseconds: 650));

    if (email.isEmpty || password.isEmpty) {
      emit(
        state.copyWith(
          status: LoginStatus.failure,
          errorMessage: 'Email and password are required.',
        ),
      );
      return;
    }

    emit(state.copyWith(status: LoginStatus.success));
  }
}

