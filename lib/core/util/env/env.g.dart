// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'env.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

class _Env {
  static const List<int> _enviedkeyapiKey = [
    2211553287,
    1768584952,
    3225809311,
    35034065,
    1694720936
  ];
  static const List<int> _envieddataapiKey = [
    2211553378,
    1768584853,
    3225809391,
    35034021,
    1694720977
  ];
  static final apiKey = String.fromCharCodes(
    List.generate(_envieddataapiKey.length, (i) => i, growable: false)
        .map((i) => _envieddataapiKey[i] ^ _enviedkeyapiKey[i])
        .toList(growable: false),
  );
}
