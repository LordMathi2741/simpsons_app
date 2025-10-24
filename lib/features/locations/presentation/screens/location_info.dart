import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:simpsons/common/ui/constants/constants.dart';

import '../../domain/location.dto.dart';

class LocationInfo extends StatelessWidget {
  final LocationDto locationDto;
  const LocationInfo({
    super.key,
    required this.locationDto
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
                  "https://cdn.thesimpsonsapi.com/200${locationDto.imagePath}",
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
                      locationDto.name!,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      locationDto.town!,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(width: 8),
                    Chip(
                      label: Text(locationDto.use!),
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
            ),
          )
        ],
      )
    );
  }
}
