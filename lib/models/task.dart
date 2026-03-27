class Task {
  int? id;
  String title;
  String note;
  String date;
  String startTime;
  String endTime;
  int remind;
  String repeat;
  int color;
  int isCompleted;

  Task({
    this.id,
    required this.title,
    required this.note,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.remind,
    required this.repeat,
    required this.color,
    required this.isCompleted,
  });

  // Ensure that title and note are not null
  Map<String, dynamic> toJson() {
    return {
      'title': title.isEmpty ? 'No Title' : title, // Fallback if title is empty
      'note': note.isEmpty ? 'No Note' : note, // Fallback if note is empty
      'date': date,
      'startTime': startTime,
      'endTime': endTime,
      'remind': remind,
      'repeat': repeat,
      'color': color,
      'isCompleted': isCompleted,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'] ?? 'No Title', // Handle missing title
      note: json['note'] ?? 'No Note', // Handle missing note
      date: json['date'],
      startTime: json['startTime'],
      endTime: json['endTime'],
      remind: json['remind'],
      repeat: json['repeat'],
      color: json['color'],
      isCompleted: json['isCompleted'],
    );
  }
}
