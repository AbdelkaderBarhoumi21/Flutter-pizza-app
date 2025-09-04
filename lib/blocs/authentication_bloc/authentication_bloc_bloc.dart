import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pizza_app/app.dart';
import 'package:user_repository/user_repository.dart';

part 'authentication_bloc_event.dart';
part 'authentication_bloc_state.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticatioState> {
  final UserRepository userRepository;
  late final StreamSubscription<MyUser?> _userSubscription;

  AuthenticationBloc({required this.userRepository})
      : super(const AuthenticatioState.unknown()) {
    _userSubscription = userRepository.user.listen((user) {
      add(AuthenticationUserChanges(user));
    });
    on<AuthenticationUserChanges>((event, emit) {
      if (event.user != MyUser.empty) {
        emit(AuthenticatioState.authenticated(event.user!));
      } else {
        emit(AuthenticatioState.unathenticated());
      }
    });
  }
  @override
  Future<void> close() {
    _userSubscription.cancel();
    return super.close();
  }
}
