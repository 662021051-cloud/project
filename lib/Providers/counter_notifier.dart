import 'package:flutter_riverpod/flutter_riverpod.dart';

class CounterNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void increement() {
    if (state < 25) state++;
  }

  void decreement() {
    if (state > 0) state--;
  }
}

final counterprovider = NotifierProvider<CounterNotifier, int>(
  CounterNotifier.new,
);
