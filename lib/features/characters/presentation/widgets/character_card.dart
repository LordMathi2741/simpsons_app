import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:simpsons/common/ui/constants/constants.dart';

import '../../domain/character.dto.dart';



class CharacterCard extends StatelessWidget {
  final CharacterDto characterDto;
  const CharacterCard({super.key, required this.characterDto});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      color: background,
      shadowColor: font.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 7,
              child: Image.network(
                "https://cdn.thesimpsonsapi.com/200${characterDto.portraitPath}",
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.image_not_supported,
                  size: 60,
                  color: Colors.grey,
                ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(
                      child: CircularProgressIndicator(
                        backgroundColor: font,
                      )
                  );
                },
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                decoration: BoxDecoration(
                  color: primary.withOpacity(0.9),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Text(
                  characterDto.name ?? "Sin nombre",
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
