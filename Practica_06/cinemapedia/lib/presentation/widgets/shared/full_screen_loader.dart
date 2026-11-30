import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FullScreenLoader extends ConsumerWidget {
  const FullScreenLoader({super.key});

  Stream<String> getLoadingMessages(List<String> messages) {
    return Stream.periodic(const Duration(milliseconds: 1200), (step) {
      return messages[step];
    }).take(messages.length);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(strings.pleaseWait),
          const SizedBox(height: 10),
          const CircularProgressIndicator(strokeWidth: 2),
          const SizedBox(height: 10),
          StreamBuilder(
            stream: getLoadingMessages(strings.loadingMessages),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return Text(strings.loading);

              return Text(snapshot.data!);
            },
          ),
        ],
      ),
    );
  }
}
