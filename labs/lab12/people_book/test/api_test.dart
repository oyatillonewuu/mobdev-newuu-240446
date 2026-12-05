import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:people_book/data/people_api.dart';
import 'package:test/test.dart';

void main() {
  test("MockClient that sends 200 OK with 'error' field in json causes ApiException", () {
    final MockClient client = MockClient((req) {
      return Future(
        () => Response(
          headers: {
            HttpHeaders.contentTypeHeader: "application/json; charset=utf-8",
          },
          jsonEncode({"error": "down"}),
          200,
        ),
      );
    });

    final PeopleApi api = PeopleApi(client: client);

    expect(
      () async => await api.getPeople(seed: "lab12"),
      throwsA(isA<ApiException>()),
    );
  });
}
