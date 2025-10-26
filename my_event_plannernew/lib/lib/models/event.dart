class Event {
  String title;
  String description;
  String category;
  DateTime dateTime;
  String? imagePath;
  String? videoPath;

  Event({
    required this.title,
    required this.description,
    required this.category,
    required this.dateTime,
    this.imagePath,
    this.videoPath,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'dateTime': dateTime.toIso8601String(),
      'imagePath': imagePath,
      'videoPath': videoPath,
    };
  }

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      title: json['title'],
      description: json['description'],
      category: json['category'],
      dateTime: DateTime.parse(json['dateTime']),
      imagePath: json['imagePath'],
      videoPath: json['videoPath'],
    );
  }
}
