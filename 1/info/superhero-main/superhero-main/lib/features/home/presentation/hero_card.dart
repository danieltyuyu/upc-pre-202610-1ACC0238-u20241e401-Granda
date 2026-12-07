import 'package:flutter/material.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;

class HeroCard extends StatelessWidget {
  final hero.Hero item;
  const new({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8),
      child: Card(
        child: Row(
          children: [
            Image.network(
              item.image,
              width: 96,
              height: 96,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => SizedBox(
                width: 96,
                height: 96,
                child: Icon(Icons.error_outline),
              ),
            ),
            Text(item.name, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
