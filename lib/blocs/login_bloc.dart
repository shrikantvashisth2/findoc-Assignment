import 'dart:async';

class LoginBloc {
  final _loginController = StreamController<bool>();

  Stream<bool> get loginStream => _loginController.stream;

  void login(String username, String password) {
    if (username == 'admin' && password == '1234') {
      _loginController.sink.add(true); // ✅ success
    } else {
      _loginController.sink.add(false); // ❌ fail
    }
  }

  void dispose() {
    _loginController.close();
  }
}
