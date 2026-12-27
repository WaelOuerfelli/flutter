import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'api_client.dart';

final apiHttpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

final apiTokenStoreProvider = Provider<ApiTokenStore>(
  (ref) => SecureApiTokenStore(),
);

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(
    tokenStore: ref.watch(apiTokenStoreProvider),
    client: ref.watch(apiHttpClientProvider),
  ),
);
