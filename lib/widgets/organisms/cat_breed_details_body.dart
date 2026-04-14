import 'package:cats_breeds_project/model/cat_breed.dart';
import 'package:cats_breeds_project/widgets/molecules/details_attribute_row.dart';
import 'package:flutter/material.dart';

class CatBreedDetailsBody extends StatelessWidget {
  final CatBreed breed;

  const CatBreedDetailsBody({super.key, required this.breed});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 32),
        const Divider(color: Colors.black12, thickness: 1),
        const SizedBox(height: 24),

        DetailAttributeRow(
          label: 'Country of Origin',
          value: breed.origin,
          icon: Icons.map_outlined,
        ),
        DetailAttributeRow(
          label: 'Intelligence',
          value: '${breed.intelligence} / 5',
          icon: Icons.psychology_outlined,
        ),
        DetailAttributeRow(
          label: 'Adaptability',
          value: '${breed.adaptability} / 5',
          icon: Icons.tune,
        ),
        DetailAttributeRow(
          label: 'Life Span',
          value: '${breed.lifeSpan} years',
          icon: Icons.favorite_border,
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
