part of 'authentication_bloc_bloc.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class AuthenticationUserChanges extends AuthenticationEvent {
  final MyUser? user;
  const AuthenticationUserChanges(this.user);
  // @override
  // List<Object> get props => [user];
}
