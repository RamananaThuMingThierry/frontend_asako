import 'package:asako/core/constants/api_endpoints.dart';
import 'package:asako/core/network/dio_client.dart';
import 'package:asako/features/tasks/data/models/task_model.dart';

class TasksApi {
  final DioClient client;

  TasksApi(this.client);

  Future<List<TaskModel>> getTasks({
    String? status,
    String? priority,
    String? date, // "YYYY-MM-DD"
  }) async {
    final res = await client.dio.get(
      ApiEndpoints.tasks,
      queryParameters: {
        if (status != null) "status": status,
        if (priority != null) "priority": priority,
        if (date != null) "date": date,
      },
    );

    final data = res.data;

    // ✅ accepte {data:[...]} ou [...]
    final list = (data is Map && data["data"] != null) ? data["data"] : data;

    return (list as List).map((e) => TaskModel.fromJson(e)).toList();
  }

  Future<TaskModel> createTask(TaskModel task) async {
    final res = await client.dio.post(ApiEndpoints.tasks, data: task.toCreateJson());
    final data = res.data;
    final json = (data is Map && data["data"] != null) ? data["data"] : data;
    return TaskModel.fromJson(json);
  }

  Future<TaskModel> updateTask(int id, TaskModel task) async {
    final res = await client.dio.put("${ApiEndpoints.tasks}/$id", data: task.toUpdateJson());
    final data = res.data;
    final json = (data is Map && data["data"] != null) ? data["data"] : data;
    return TaskModel.fromJson(json);
  }

  Future<void> deleteTask(int id) async {
    await client.dio.delete("${ApiEndpoints.tasks}/$id");
  }
}
