class Diary {
  String title;
  String content;
  String date;
  String? imagePath;
  bool reminder;

  Diary({
    required this.title,
    required this.content,
    required this.date,
    this.imagePath,
    this.reminder = false,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'content': content,
    'date': date,
    'imagePath': imagePath,
    'reminder': reminder,
  };

  factory Diary.fromJson(Map<String, dynamic> json) => Diary(
    title: json['title'],
    content: json['content'],
    date: json['date'],
    imagePath: json['imagePath'],
    reminder: json['reminder'] ?? false,
  );
}