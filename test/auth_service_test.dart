import 'package:campus_auth/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('shows a clear message for bad login credentials', () {
    final message = AuthService.messageForError(
      FirebaseAuthException(code: 'invalid-credential'),
    );

    expect(message, 'Email or password is incorrect.');
  });

  test('shows a clear message for an existing account', () {
    final message = AuthService.messageForError(
      FirebaseAuthException(code: 'email-already-in-use'),
    );

    expect(message, 'An account already exists for that email.');
  });
}
