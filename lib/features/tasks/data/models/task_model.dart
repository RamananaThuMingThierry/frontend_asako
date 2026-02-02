enum TaskStatus { todo, doing, done }
enum TaskPriority { base, moyen, haute }

TaskStatus taskStatusFromString(String? v) {
  switch (v) {
    case "doing":
      return TaskStatus.doing;
    case "done":
      return TaskStatus.done;
    case "todo":
    default:
      return TaskStatus.todo;
  }
}

String taskStatusToString(TaskStatus s) => s.name;

TaskPriority taskPriorityFromString(String? v) {
  switch (v) {
    case "moyen":
      return TaskPriority.moyen;
    case "haute":
      return TaskPriority.haute;
    case "base":
    default:
      return TaskPriority.base;
  }
}

String taskPriorityToString(TaskPriority p) => p.name;

class TaskModel {
  final int id;
  final String title;
  final String? description;
  final String date; // "YYYY-MM-DD"
  final String? time; // "HH:MM"
  final TaskStatus status;
  final TaskPriority priority;
  final int userId;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.status,
    required this.priority,
    required this.userId,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: (json["id"] as num).toInt(),
      title: json["title"] ?? "",
      description: json["description"],
      date: json["date"] ?? "",
      time: json["time"],
      status: taskStatusFromString(json["status"]),
      priority: taskPriorityFromString(json["priority"]),
      userId: (json["user_id"] as num).toInt(),
    );
  }

  Map<String, dynamic> toCreateJson() {
    return {
      "title": title,
      "description": description,
      "date": date,
      "time": time, // null accepté
      "status": taskStatusToString(status),
      "priority": taskPriorityToString(priority),
    };
  }

  Map<String, dynamic> toUpdateJson() => toCreateJson();
}
