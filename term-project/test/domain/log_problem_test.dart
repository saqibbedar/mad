import 'package:crop_and_weather_advisor/domain/entities/user_profile.dart';
import 'package:crop_and_weather_advisor/domain/repositories/problems_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/profile_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/weather_repository.dart';
import 'package:crop_and_weather_advisor/domain/services/photo_store.dart';
import 'package:crop_and_weather_advisor/domain/usecases/log_problem.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockProblems extends Mock implements ProblemsRepository {}

class MockProfile extends Mock implements ProfileRepository {}

class MockWeather extends Mock implements WeatherRepository {}

class MockPhotos extends Mock implements PhotoStore {}

void main() {
  late MockProblems problems;
  late MockWeather weather;
  late MockPhotos photos;
  late LogProblem log;

  Future<void> anyAdd() => problems.add(
    category: any(named: 'category'),
    cropId: any(named: 'cropId'),
    cropType: any(named: 'cropType'),
    cropName: any(named: 'cropName'),
    note: any(named: 'note'),
    photoPath: any(named: 'photoPath'),
    weather: any(named: 'weather'),
  );

  setUp(() {
    problems = MockProblems();
    weather = MockWeather();
    photos = MockPhotos();
    final profile = MockProfile();
    log = LogProblem(problems, profile, weather, photos);
    when(profile.get)
        .thenAnswer((_) async => const UserProfile(lat: 1, lng: 2));
    when(() => weather.cached(lat: 1, lng: 2))
        .thenThrow(Exception('cache unreadable'));
    when(() => photos.save('tmp')).thenAnswer((_) async => 'stored');
    when(() => photos.delete(any())).thenAnswer((_) async {});
    when(anyAdd).thenAnswer((_) async {});
  });

  test('stores the photo, then removes the temporary one', () async {
    await log(category: 'pests', photoPath: 'tmp');
    verify(() => problems.add(category: 'pests', photoPath: 'stored'));
    verify(() => photos.delete('tmp'));
    verifyNever(() => photos.delete('stored'));
  });

  test('a failed save leaves no stray copy and keeps the original', () async {
    when(anyAdd).thenThrow(Exception('disk full'));
    await expectLater(
      log(category: 'pests', photoPath: 'tmp'),
      throwsException,
    );
    verify(() => photos.delete('stored'));
    verifyNever(() => photos.delete('tmp'));
  });

  test('unreadable weather does not stop the log', () async {
    await log(category: 'spots');
    verify(() => problems.add(category: 'spots'));
  });
}
