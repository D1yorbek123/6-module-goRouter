import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:vazifa/main.dart';
import 'package:vazifa/services/api_service.dart';

void main() {
  testWidgets('app starts from splash screen', (tester) async {
    await tester.pumpWidget(const ShopInApp());

    expect(find.text('S H O P I N'), findsOneWidget);
  });

  test(
    'logs in a FakeStore user when auth endpoint rejects a valid user',
    () async {
      final client = _FakeStoreClient();
      final service = ApiService(client: client);

      final session = await service.login(
        emailOrUsername: 'morrison@gmail.com',
        password: '83r5^_',
      );

      expect(session.user.username, 'mor_2314');
      expect(session.token, isNotEmpty);
    },
  );
}

class _FakeStoreClient extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (request.url.path == '/users') {
      return http.StreamedResponse(
        Stream.value(
          utf8.encode('''[
            {
              "id": 3,
              "email": "morrison@gmail.com",
              "username": "mor_2314",
              "password": "83r5^_",
              "name": {"firstname": "mark", "lastname": "morrison"}
            }
          ]'''),
        ),
        200,
      );
    }

    return http.StreamedResponse(Stream.value([]), 401);
  }
}
