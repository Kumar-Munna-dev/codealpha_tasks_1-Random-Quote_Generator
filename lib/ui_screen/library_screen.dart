import 'package:codealpha_random_quote_generator/data_handler/all_file_provider.dart';
import 'package:codealpha_random_quote_generator/ui_screen/drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // FIX #1: renamed duplicate `_` params to valid unique names.
    return Consumer<AllFileProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Library')),

          drawer: drawer(context),

          body: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Library', style: textTheme.titleLarge),
                const SizedBox(height: 4),
                const Text('Your curated collection of timeless wisdom.'),
                const SizedBox(height: 10),

                provider.allfavoriteQuote.isEmpty
                    // FIX #5: fixed typo in empty-state message.
                    ? const Center(child: Text('No favourite quotes here.'))
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: provider.allfavoriteQuote.length,
                        itemBuilder: (context, index) {
                          final favoriteQuote =
                              provider.allfavoriteQuote[index];

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Card(
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.format_quote, size: 28),
                                    const SizedBox(height: 8),

                                    // FIX #4: removed redundant interpolation,
                                    // added null fallback.
                                    Text(
                                      favoriteQuote.quote ?? '',
                                      style: textTheme.titleMedium,
                                    ),

                                    const SizedBox(height: 10),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        // FIX #4: removed redundant interpolation,
                                        // added null fallback.
                                        Text(
                                          favoriteQuote.author ?? 'Unknown',
                                        ),

                                        Row(
                                          children: [
                                            // FIX #3: share button was a no-op,
                                            // now calls provider.shareImage().
                                            IconButton(
                                              onPressed: () =>
                                                  provider.shareImage(),
                                              icon: const Icon(Icons.share),
                                            ),

                                            // FIX #2: fixed typo
                                            // deleteFovoriteQuote →
                                            // deleteFavoriteQuote.
                                            IconButton(
                                              onPressed: () {
                                                provider.deleteFavoriteQuote(
                                                  favoriteQuote.id!,
                                                );
                                              },
                                              icon: const Icon(
                                                Icons.favorite,
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}