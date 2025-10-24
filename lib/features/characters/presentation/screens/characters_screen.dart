import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpsons/common/ui/constants/constants.dart';
import 'package:simpsons/shared/presentation/widgets/custom_navigation_bar.dart';

import '../provider/character_provider.dart';
import '../widgets/character_card.dart';
import 'character_info.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _initialized = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final appProvider = context.read<CharacterProvider>();
      _setupScrollListener(appProvider);
      appProvider.loadPage();
      _initialized = true;
    }
  }

  void _setupScrollListener(CharacterProvider appProvider) {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        appProvider.loadPage();
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomNavigationBar(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110),
        child: Padding(
          padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
          child: AppBar(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
              side: const BorderSide(width: 2),
            ),
            centerTitle: true,
            backgroundColor: primary,
            title: Text(
              "Simpsons",
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Text(
                "Personajes",
             textAlign: TextAlign.start,
             style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
          Expanded(
            child: Consumer<CharacterProvider>(
              builder: (BuildContext context, app, Widget? child) {
                return GridView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: app.characters.length + (app.isLoading ? 2 : 0),
                  itemBuilder: (context, index) {
                    if (index >= app.characters.length) {
                      return const Center(
                          child: CircularProgressIndicator(
                            backgroundColor: font,
                          )
                      );
                    }
                    return GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(
                            builder: (_) =>
                                CharacterInfo(
                                    characterDto: app.characters[index]
                                )
                        ));
                      },
                      child: CharacterCard(
                          characterDto: app.characters[index]
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
