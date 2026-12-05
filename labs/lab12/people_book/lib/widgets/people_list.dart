import 'package:flutter/material.dart';
import 'package:people_book/models/person.dart';
import 'package:people_book/widgets/person_tile.dart';

class PeopleListWidget extends StatelessWidget {
  const PeopleListWidget(
    this.people, {
    super.key,
    required this.onLoadMore,
    this.isLoadingMore = false,
  });

  final Future<void> Function() onLoadMore;
  final List<Person> people;
  final bool isLoadingMore;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.0,
      children: [
        Expanded(
          child: ListView(
            children: [for (final person in people) PersonTileWidget(person)],
          ),
        ),
        if (isLoadingMore) const CircularProgressIndicator(),
        ElevatedButton(
          onPressed: (isLoadingMore) ? null : onLoadMore,
          child: Text("Load more (${people.length} shown)"),
        ),
        SizedBox(height: 3.0),
      ],
    );
  }
}
