class ResetData {
  final String _email;
  final String _code;
  final String _password;

  ResetData(this._email, this._code, this._password);

  String get email => _email;
  String get code => _code;
  String get password => _password;
}
