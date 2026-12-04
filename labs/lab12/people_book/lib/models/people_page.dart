import 'package:people_book/models/person.dart';

class PeoplePage {
  const PeoplePage({
    required this.people,
    required this.seed,
    required this.page,
  });

  final List<Person> people;
  final String seed;
  final int page;

  factory PeoplePage.fromJson(Map<String, dynamic> json) {
    final results = (json["results"] as List).cast<Map<String, dynamic>>();
    final info = json["info"] as Map<String, dynamic>;
    return PeoplePage(
      people: results.map((personJson) => Person.fromJson(personJson)).toList(),
      seed: info["seed"] as String,
      page: info["page"] as int,
    );
  }
}
