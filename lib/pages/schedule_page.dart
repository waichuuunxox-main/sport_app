import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/data_provider.dart';
import '../widgets/match_card.dart';
import '../widgets/refresh_button.dart';

class SchedulePage extends ConsumerWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matches = ref.watch(scheduleProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('賽程'), actions: const [RefreshButton()]),
      body: matches.when(
        data: (data) => ListView.builder(
          itemCount: data.length,
          itemBuilder: (_, i) => MatchCard(match: data[i]),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('錯誤：$e')),
      ),
    );
  }
}