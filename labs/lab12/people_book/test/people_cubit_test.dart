import 'dart:convert';
import 'dart:io';

import 'package:bloc_test/bloc_test.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:people_book/cubit/people_cubit.dart';
import 'package:people_book/data/people_api.dart';
import 'package:test/expect.dart';

void main() {
  final sampleJson = jsonDecode(
    File("./test/fixtures/people.json").readAsStringSync(),
  );
  final successMockClient = MockClient((request) {
    final String json = jsonEncode(sampleJson);
    return Future(
      () => Response(
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json; charset=utf-8',
        },
        json,
        200,
      ),
    );
  });
  blocTest<PeopleCubit, PeopleState>(
    "calling load() gives [PeopleLoading, PeopleLoaded]",
    build: () => PeopleCubit(PeopleApi(client: successMockClient)),
    act: (bloc) => bloc.load(),
    expect: () => [isA<PeopleLoading>(), isA<PeopleLoaded>()],
  );
}
