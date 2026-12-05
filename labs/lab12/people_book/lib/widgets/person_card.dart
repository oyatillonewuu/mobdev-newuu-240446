import 'package:flutter/material.dart';
import 'package:people_book/models/person.dart';

class PersonCardWidget extends StatelessWidget {
  const PersonCardWidget(this.person, {super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
      surfaceTintColor: Colors.white24,
      elevation: 5.0,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: ListView(
          children: [
            Image.network(
              person.thumbnail,
              fit: BoxFit.fitWidth,
              errorBuilder: (_, _, _) => Icon(Icons.image_not_supported),
            ),
            SizedBox(height: 10.0),
            Text(person.fullName, style: textTheme.titleLarge),
            SizedBox(height: 10.0),
            InfoCard(
              title: "Contacts",
              values: [("Email", person.email), ("Phone", person.phone)],
            ),
            SizedBox(height: 10.0),
            InfoCard(
              title: "Info",
              values: [
                ("Age", person.age.toString()),
                ("Birth date", person.birthday.toString()),
              ],
            ),
            SizedBox(height: 10.0),
            InfoCard(
              title: "Location",
              values: [
                ("Latitude", person.latitude.toString()),
                ("Longitude", person.longitude.toString()),
              ],
            ),
            SizedBox(height: 10.0),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.title, required this.values});

  final String title;
  final List<(String, String)> values;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsetsGeometry.all(10.0),
        child: Column(
          mainAxisSize: .max,
          children: [
            Text(title, style: textTheme.titleMedium),
            Wrap(
              children: [
                for (final (label, value) in values)
                  Card(
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(10.0),
                      child: Row(
                        mainAxisSize: .min,
                        children: [
                          Text("$label: ", style: textTheme.labelLarge),
                          Text(value, style: textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
