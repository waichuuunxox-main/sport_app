import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../models/match_model.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final scheduleProvider = FutureProvider<List<Match>>((ref) async {
  final api = ref.read(apiServiceProvider);
  return api.fetchSchedule();
});

// 其他 provider 可依此擴充：resultProvider, standingsProvider, scorersProvider