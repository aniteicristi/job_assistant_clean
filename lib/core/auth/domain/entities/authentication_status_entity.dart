abstract class AuthenticationStatusEntity {
  const AuthenticationStatusEntity();

  bool get isAuthenticated;
  bool get isUnauthenticated;
}

class UnauthenticatedStatusEntity extends AuthenticationStatusEntity {
  @override
  bool get isAuthenticated => false;

  @override
  bool get isUnauthenticated => true;
}

class AuthenticatedStatusEntity extends AuthenticationStatusEntity {
  AuthenticatedStatusEntity(this.userId);

  final String userId;

  @override
  bool get isAuthenticated => true;

  @override
  bool get isUnauthenticated => false;
}
