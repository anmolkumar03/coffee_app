import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/coffee_provider.dart';
import '../widgets/coffee_card.dart';
import '../core/constants.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch coffee data when the screen is first loaded.
    // `listen: false` is important here because we are in `initState`.
    Provider.of<CoffeeProvider>(context, listen: false).fetchCoffees();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: Consumer<CoffeeProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.coffees.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage.isNotEmpty) {
            return Center(
              child: Text(
                '${AppConstants.errorMessage}\n${provider.errorMessage}',
              ),
            );
          }

          if (provider.coffees.isEmpty) {
            return const Center(child: Text(AppConstants.noDataMessage));
          }

          return ListView.builder(
            itemCount: provider.coffees.length,
            itemBuilder: (context, index) {
              final coffee = provider.coffees[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(coffee: coffee),
                    ),
                  );
                },
                child: CoffeeCard(coffee: coffee),
              );
            },
          );
        },
      ),
    );
  }
}
