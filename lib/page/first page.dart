import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:project/Providers/Theme.dart';
import 'package:project/Providers/counter_notifier.dart';

class firstpage extends ConsumerWidget {
  const firstpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterprovider);
    final theme = ref.watch(themeprovider);
    return Scaffold(
      appBar: AppBar(
        title: Text('First Page'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(themeprovider.notifier).toggleTheme();
            },
            icon: Icon(
              theme == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode_outlined,
            ),
          ),
        ],
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                ref.read(counterprovider.notifier).decreement();
              },
              icon: Icon(Icons.remove_circle),
            ),
            Text(counter.toString()),
            IconButton(
              onPressed: () {
                ref.read(counterprovider.notifier).increement();
              },
              icon: Icon(Icons.add_circle),
            ),
          ],
        ),
      ),
    );
  }
}
