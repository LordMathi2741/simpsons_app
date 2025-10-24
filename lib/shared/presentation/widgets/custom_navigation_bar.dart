import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpsons/common/ui/constants/constants.dart';
import 'package:simpsons/shared/presentation/providers/app_provider.dart';

import '../../../features/characters/presentation/screens/characters_screen.dart';
import '../../../features/episodes/presentation/screens/episodes_screen.dart';
import '../../../features/locations/presentation/screens/location_screen.dart';


class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    const List<Widget> screens = [
      CharactersScreen(),
      EpisodeScreen(),
      LocationScreen()
    ];
    final appProvider = context.watch<AppProvider>();
    return BottomNavigationBar(
        currentIndex: appProvider.currentIndex,
        onTap: (newIndex){
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (_) => screens[appProvider.currentIndex]
              )
          );
          appProvider.setCurrentIndex(newIndex);
        },
        iconSize: 60,
        backgroundColor: primary,
        selectedItemColor: font,
        useLegacyColorScheme: false,
        items: [
          BottomNavigationBarItem(
              icon: Image.asset(
                "assets/images/characters.png",
                width: 90,
                height: 90,
              ),
              label: ""
          ),
          BottomNavigationBarItem(
              icon: Image.asset(
                "assets/images/episodes.png",
                width: 90,
                height: 90,
              ),
            label: ""
          ),
          BottomNavigationBarItem(
              icon: Image.asset(
                "assets/images/locations.png",
                width: 90,
                height: 90,
              ),
            label: ""
          )
        ]
    );
  }
}
