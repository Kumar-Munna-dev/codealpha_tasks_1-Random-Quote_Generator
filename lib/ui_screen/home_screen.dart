import 'package:codealpha_random_quote_generator/data_handler/all_file_provider.dart';
import 'package:codealpha_random_quote_generator/ui_screen/drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Quotes'), centerTitle: true),

      drawer: drawer(context),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header image with gradient fade
            Container(
              height: 200,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ShaderMask(
                shaderCallback: (rect) {
                  return const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black, Colors.transparent],
                  ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
                },
                blendMode: BlendMode.dstIn,
                child: Image.asset(
                  'assets/images/tree.jpg',
                  opacity: const AlwaysStoppedAnimation(.5),
                  fit: BoxFit.fill,
                ),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: 350,
              height: 400,
              child: Consumer<AllFileProvider>(
                builder: (context, provider, child) {
                  return Stack(
                    children: [
                      // Background image
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            'assets/images/${provider.img}.jpeg',
                            fit: BoxFit.cover,
                            opacity: const AlwaysStoppedAnimation(.4),
                          ),
                        ),
                      ),

                      // Quote content
                      provider.allQuotes.isEmpty
                          ? const Center(child: CircularProgressIndicator())
                          : RepaintBoundary(
                              key: provider.globalKey,
                              child: Center(
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 10,
                                        offset: Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Icon(
                                            Icons.format_quote,
                                            size: 30,
                                          ),
                                          Row(
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  provider.saveQuotesFavorite();
                                                },
                                                icon: provider.savedQuoteId > 0
                                                    ? const Icon(
                                                        Icons.favorite,
                                                        color: Colors.red,
                                                      )
                                                    : const Icon(
                                                        Icons.favorite_border,
                                                      ),
                                              ),
                                              IconButton(
                                                onPressed: () {
                                                  provider.shareImage();
                                                },
                                                icon: const Icon(Icons.share),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Text(
                                        '❝ ${provider.allQuotes[provider.quotes].quote} ❞',
                                        textAlign: TextAlign.center,
                                        style: textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),

                                      Text(
                                        provider
                                                .allQuotes[provider.quotes]
                                                .author ??
                                            'Unknown',
                                        style: textTheme.titleSmall?.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.read<AllFileProvider>().updateImg();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('NEW QUOTE'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
