import 'generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// its [hello] method.
class GreetingEndpoint extends Endpoint {
  /// Returns a personalized greeting message: "Hello {name}".
  Future<Greeting> hello(Session session, String name) async {
    return Greeting(
      message: 'Hello $name',
      author: 'Serverpod',
      timestamp: DateTime.now(),
    );
  }

  /// Adds two numbers and returns the sum.
  Future<int> addNumbers(Session session, int numOne, int numTwo) async {
    return numOne + numTwo;
  }
}
