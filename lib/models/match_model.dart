class Match {
  final String homeTeam;
  final String awayTeam;
  final DateTime date;
  final String status;

  Match({required this.homeTeam, required this.awayTeam, required this.date, required this.status});

  factory Match.fromJson(Map<String, dynamic> json) => Match(
    homeTeam: json['homeTeam']['name'],
    awayTeam: json['awayTeam']['name'],
    date: DateTime.parse(json['utcDate']),
    status: json['status'],
  );
}