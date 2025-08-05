class UserSession {
  // private constructor
  UserSession._private();

  // single static instance
  static final UserSession _instance = UserSession._private();

  // factory constructor to always return the same instance
  factory UserSession()=>_instance;

  // your username variable
  String? username;
// optionally you could add other user info too
}
