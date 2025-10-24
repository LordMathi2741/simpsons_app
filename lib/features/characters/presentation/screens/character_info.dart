import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:simpsons/common/ui/constants/constants.dart';

import '../../domain/character.dto.dart';

class CharacterInfo extends StatelessWidget {
  final CharacterDto characterDto;
  const CharacterInfo({
    super.key,
    required this.characterDto
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned:true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: background,
                child: Image.network(
                  "https://cdn.thesimpsonsapi.com/200${characterDto.portraitPath}",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
                padding: const EdgeInsets.all(16),
                child:  Column(
                  spacing: 10.0,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      characterDto.name!,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      characterDto.phrases!.map((phrase) => phrase).join(",").toString(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      characterDto.birthdate != null ?
                      "Birthdate: ${characterDto.birthdate}" : "No birthdate known",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      characterDto.occupation ?? "No occupation available",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Row(
                      children: [
                        Chip(
                            label: Text(characterDto.status!),
                            backgroundColor: font,
                          side: BorderSide(
                            color: Colors.transparent
                          ),
                          labelStyle: TextStyle(
                            color: primary,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(width: 8),
                        Chip(
                            label: Text(characterDto.gender!),
                          backgroundColor: font,
                          side: BorderSide(
                              color: Colors.transparent
                          ),
                          labelStyle: TextStyle(
                              color: primary,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(width: 8),
                        Chip(
                          label: Text(
                            characterDto.age != null ?
                              "${characterDto.age.toString()} Years"
                                : "Unknown"
                          ),
                          backgroundColor: font,
                          side: BorderSide(
                              color: Colors.transparent
                          ),
                          labelStyle: TextStyle(
                              color: primary,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
            ),
          )
        ],
      )
    );
  }
}
