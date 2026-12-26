class Session {
  int duration;
  String date;

  Session({
    required this.duration,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'duration': duration,
      'date': date,
    };
  }

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      duration: json['duration'],
      date: json['date'],
    );
  }
}