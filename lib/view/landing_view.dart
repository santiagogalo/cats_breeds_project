import 'package:cats_breeds_project/controller/cat_breed_scrope.dart';
import 'package:cats_breeds_project/view/detail_view.dart';
import 'package:cats_breeds_project/widgets/atoms/search_input.dart';
import 'package:cats_breeds_project/widgets/organisms/cat_breed_card.dart';
import 'package:flutter/material.dart';

class LandingView extends StatelessWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = CatBreedScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Catbreeds'), centerTitle: true),
      body: Column(
        children: [
          SearchInput(onChanged: (query) => provider.searchBreeds(query)),
          Expanded(
            child: ListenableBuilder(
              listenable: provider,
              builder: (context, _) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.errorMessage != null) {
                  return Center(child: Text(provider.errorMessage!));
                }

                if (provider.filteredBreeds.isEmpty) {
                  return const Center(child: Text('No breeds were found'));
                }

                return ListView.builder(
                  itemCount: provider.filteredBreeds.length,
                  itemBuilder: (context, index) {
                    final breed = provider.filteredBreeds[index];
                    return CatBreedCard(
                      breed: breed,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailView(breed: breed),
                          ),
                        );
                      },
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
