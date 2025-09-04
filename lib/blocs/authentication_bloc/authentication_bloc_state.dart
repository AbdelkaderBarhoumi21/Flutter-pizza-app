part of 'authentication_bloc_bloc.dart';

enum AuthenticationStatus { authenticated, unathenticated, unknown }

class AuthenticatioState extends Equatable {
  final AuthenticationStatus status;
  final MyUser? user;
  const AuthenticatioState._({
    this.status = AuthenticationStatus.unknown,
    this.user,
  });
  const AuthenticatioState.unknown() : this._();
  const AuthenticatioState.authenticated(MyUser myUser)
      : this._(status: AuthenticationStatus.authenticated, user: myUser);
  const AuthenticatioState.unathenticated()
      : this._(status: AuthenticationStatus.unathenticated);
  @override
  List<Object?> get props => [status, user];
}
