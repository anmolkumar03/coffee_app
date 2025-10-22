import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/coffee.dart';
import '../core/app_color.dart';
import '../providers/coffee_provider.dart';

class DetailScreen extends StatelessWidget {
  final Coffee coffee;
  const DetailScreen({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(coffee.title),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Coffee Image
            Hero(
              tag: 'coffee_${coffee.id}',
              child: Image.network(coffee.image, fit: BoxFit.fitWidth),
            ),
            const SizedBox(height: 16),

            // Coffee Info
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coffee.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Consumer<CoffeeProvider>(
                    builder: (context, provider, child) {
                      // Use a FutureBuilder to handle the async translation.
                      return FutureBuilder<String>(
                        // Check if a translation is already cached.
                        future: provider.translateDescription(coffee),
                        builder: (context, snapshot) {
                          // Show original description while loading or if there's an error.
                          if (snapshot.connectionState ==
                                  ConnectionState.waiting &&
                              !provider.hasTranslatedDescription(coffee.id)) {
                            return Text(
                              coffee.description,
                              style: Theme.of(context).textTheme.bodyMedium,
                            );
                          }
                          // Show the translated text once available, or the original on error.
                          return Text(
                            snapshot.hasData && snapshot.data!.isNotEmpty
                                ? snapshot.data!
                                : coffee.description, // Fallback
                            style: Theme.of(context).textTheme.bodyMedium,
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Ingredients:",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ...coffee.ingredients.map(
                    (ing) => Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Text("• $ing"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
