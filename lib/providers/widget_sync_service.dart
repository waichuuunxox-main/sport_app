import 'package:flutter/services.dart';

const platform = MethodChannel('com.maksim.football/channel');

Future<void> saveMatchToWidget(Match match) async {
  await platform.invokeMethod('saveMatch', {
    'homeTeam': match.homeTeam,
    'awayTeam': match.awayTeam,
    'matchTime': match.date.toIso8601String(),
  });
}