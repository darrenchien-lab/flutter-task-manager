import 'package:get/get.dart';
import 'package:todo/db/db_helper.dart';
import 'package:todo/models/task.dart';

class TaskController extends GetxController {
  final RxList<Task> taskList = <Task>[].obs;

  // Initialize DB when controller is loaded
  @override
  void onInit() {
    super.onInit();
    DBHelper.initDb();  // Ensure DB is initialized
  }

  // Add task to DB
  Future<int> addTask({Task? task}) async {
    if (task == null) {
      print("Cannot add null task");
      return -1;
    }
    return DBHelper.insert(task);
  }

  // Fetch all tasks from DB
  Future<void> getTasks() async {
    final List<Map<String, dynamic>> tasks = await DBHelper.query();
    taskList.assignAll(tasks.map((data) => Task.fromJson(data)).toList());
  }

  // Delete task from DB
  void deleteTasks(Task task) async {
    await DBHelper.delete(task);
    getTasks();
  }

  // Delete all tasks from DB
  void deleteAllTasks() async {
    await DBHelper.deleteAll();
    getTasks();
  }

  // Mark task as completed
  void markTaskAsCompleted(int id) async {
    await DBHelper.update(id);
    getTasks();
  }
}
