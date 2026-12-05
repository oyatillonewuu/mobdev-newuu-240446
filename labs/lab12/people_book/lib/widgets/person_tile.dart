import 'package:flutter/material.dart';
import 'package:people_book/models/person.dart';
import 'package:people_book/screens/details_screen.dart';

const double imageWidth = 200;

class PersonTileWidget extends StatelessWidget {
  const PersonTileWidget(this.person, {super.key});

  final Person person;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipOval(
        child: SizedBox.fromSize(
          size: Size.fromRadius(25),
          child: Image.network(
            person.thumbnail,
            // width: imageWidth,
            errorBuilder: (_, _, _) {
              return const SizedBox(
                width: imageWidth,
                child: Icon(Icons.image_not_supported, color: Colors.grey),
              );
            },
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(person.fullName),
      subtitle: Text("${person.city}, ${person.country} ∙ ${person.nat}"),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsScreen(person)),
        );
      },
    );
  }
}
