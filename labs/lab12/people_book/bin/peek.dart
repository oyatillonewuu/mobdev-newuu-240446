// ignore_for_file: avoid_print
import 'dart:convert';

import 'package:http/http.dart' as http;

Future<void> main() async {
  // final String? presetSeed = null;
  final String? presetSeed = "lab12";

  final String resultsCount = '3';

  final String? nat = 'us,gb,nl';
  // final String? nat = null;
  //
  // final String? gender = "female";
  final String? gender = null;

  final uri = Uri.https('randomuser.me', '/api/1.4/', {
    'results': resultsCount,
    'nat': ?nat,
    'seed': ?presetSeed,
    'gender': ?gender,
  });

  final response = await http.get(uri);
  assert(response.statusCode == 200); // 200

  final json = jsonDecode(response.body) as Map<String, dynamic>;
  final people = json['results'] as List; // the data is wrapped

  assert(people.length == 3); // 3

  for (final p in people) {
    print(
      '${p['name']['first']}: ${p['location']['postcode'].runtimeType}, ${p['nat']}, ${p['gender']}',
    );
  }

  print("");
  print("Preset Seed: $presetSeed");
  print("Preset gender: $gender");
  print(json['info']);
  // seed, results, page, version
}
