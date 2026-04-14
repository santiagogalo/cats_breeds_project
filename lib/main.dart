import 'package:cats_breeds_project/controller/cat_breed_provider.dart';
import 'package:cats_breeds_project/controller/cat_breed_scrope.dart';
import 'package:cats_breeds_project/service/cat_service.dart';
import 'package:cats_breeds_project/view/splash_view.dart';
import 'package:flutter/material.dart';

void main() {
  final apiService = CatApiService();
  final catBreedProvider = CatBreedProvider(apiService: apiService);

  runApp(
    CatBreedScope(
      provider: catBreedProvider,
      child: const MyApp(), // MyApp ya no pide el provider
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pragma Catbreeds',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: SplashView(),
    );
  }
}
