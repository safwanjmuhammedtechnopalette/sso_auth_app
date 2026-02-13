import 'dart:convert';
import 'dart:math';

class TokenUtil {
  static String generateToken(int length) {
    final random = Random.secure();
    final values = List<int>.generate(length, (i) => random.nextInt(256));
    return base64Url.encode(values).substring(0, length);
  }
}