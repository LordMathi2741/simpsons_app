import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:simpsons/shared/presentation/screens/home_screen.dart';

import '../../../features/characters/presentation/screens/characters_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    PageController controller = PageController();
    return PageView(
      scrollDirection: Axis.vertical,
      controller: controller,
      children: [
        HomeScreen(),
        CharactersScreen()
      ],
    );
  }
}
