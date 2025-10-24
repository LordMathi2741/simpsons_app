import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:simpsons/common/ui/constants/constants.dart';

import '../../domain/episode.dto.dart';

class EpisodeInfo extends StatelessWidget {
  final EpisodeDto episodeDto;
  const EpisodeInfo({
    super.key,
    required this.episodeDto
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
                  "https://cdn.thesimpsonsapi.com/200${episodeDto.imagePath}",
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
                      episodeDto.name!,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      episodeDto.synopsis!,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      episodeDto.airdate != null ?
                     "Release date ${episodeDto.airdate}": "Unknown release date",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Chip(
                            label: Text(""
                                "Season ${episodeDto.season.toString()}"
                                ""),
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
                            label: Text(""
                                "Episode ${episodeDto.episodeNumber.toString()}"
                                ""),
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
