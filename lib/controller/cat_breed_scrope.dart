import 'package:cats_breeds_project/controller/cat_breed_provider.dart';
import 'package:flutter/material.dart';

class CatBreedScope extends InheritedNotifier<CatBreedProvider> {
  const CatBreedScope({
    super.key,
    required CatBreedProvider provider,
    required super.child,
  }) : super(notifier: provider);

  static CatBreedProvider of(BuildContext context, {bool listen = true}) {
    if (listen) {
      return context
          .dependOnInheritedWidgetOfExactType<CatBreedScope>()!
          .notifier!;
    } else {
      final element = context
          .getElementForInheritedWidgetOfExactType<CatBreedScope>();
      return (element?.widget as CatBreedScope).notifier!;
    }
  }
}
