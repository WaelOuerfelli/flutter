import 'dart:convert';
import 'package:crypto/crypto.dart';

/// Hash du PIN : on ne stocke jamais le PIN en clair.
String hashPin(String pin, String salt) =>
    sha256.convert(utf8.encode('$salt:$pin')).toString();
