import '../entities/problem_log.dart';

abstract class ProblemsRepository {
  /// Logged problems, newest first. Emits again after every change.
  Stream<List<ProblemLog>> watchAll();

  Future<void> add({
    required String category,
    String? cropId,
    String? cropType,
    String? cropName,
    String? note,
    String? photoPath,
    WeatherSnapshot? weather,
  });
  Future<void> remove(String id);

  /// Undoes [remove].
  Future<void> restore(String id);
}
