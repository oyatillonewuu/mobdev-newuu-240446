import 'dart:convert';
import 'dart:io';

import 'package:people_book/models/person.dart';
import 'package:test/test.dart';
import 'package:people_book/models/people_page.dart';

void main() {
  final String samplePeoplePath = "./test/fixtures/people.json";
  final String intPostCodePersonSamplePath =
      "./test/fixtures/person_int_postcode.json";
  final String nullIdValuePersonSamplePath =
      "./test/fixtures/person_null_id_value.json";

  test(
    '''
\n\tthe fixture gives [parsed PeoplePage with] three
\tpeople with a String postcode and double coordinates\n
''',
    () {
      final Map<String, dynamic> json = jsonDecode(
        File(samplePeoplePath).readAsStringSync(),
      );

      final parsedPeoplePage = PeoplePage.fromJson(json);

      expect(parsedPeoplePage.people.length, equals(3));
      for (final person in parsedPeoplePage.people) {
        expect(person.postcode.runtimeType, TypeMatcher<String>);
        expect(person.latitude.runtimeType, TypeMatcher<String>);
        expect(person.longitude.runtimeType, TypeMatcher<String>);
      }
    },
  );

  test(
    '''
\n\tparsing does not crash on integer postcode and
\tid.value being null\n
''',
    () {
      final Map<String, dynamic> jsonIntPostcode = jsonDecode(
        File(intPostCodePersonSamplePath).readAsStringSync(),
      );
      final Map<String, dynamic> jsonNullIdValue = jsonDecode(
        File(nullIdValuePersonSamplePath).readAsStringSync(),
      );

      expect(() => Person.fromJson(jsonIntPostcode), returnsNormally);
      expect(() => Person.fromJson(jsonNullIdValue), returnsNormally);
    },
  );
}
