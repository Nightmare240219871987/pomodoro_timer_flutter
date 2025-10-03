class Task {
  String title;
  int time;
  String ownerId;
  String id;
  bool isMarked;

  Task({
    required this.title,
    required this.time,
    required this.ownerId,
    required this.id,
    required this.isMarked,
  });

  Map<String, dynamic> toMap() {
    return {"ownerId": ownerId, "taskTime": time, "taskTitle": title};
  }
}
