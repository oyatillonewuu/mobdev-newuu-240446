import 'package:flutter/material.dart';
import 'package:people_book/models/person.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen(this.person, {super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(person.fullName)));
  }
}
