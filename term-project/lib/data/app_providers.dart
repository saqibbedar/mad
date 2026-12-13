import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/sample_data.dart';

class LocationState {
  const LocationState({
    required this.selectedDistrict,
    required this.latitude,
    required this.longitude,
    required this.isPinned,
  });

  final DistrictOption selectedDistrict;
  final double latitude;
  final double longitude;
  final bool isPinned;

  LocationState copyWith({
    DistrictOption? selectedDistrict,
    double? latitude,
    double? longitude,
    bool? isPinned,
  }) {
    return LocationState(
      selectedDistrict: selectedDistrict ?? this.selectedDistrict,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}

class LocationNotifier extends Notifier<LocationState> {
  @override
  LocationState build() {
    final initial = sampleDistricts.first;
    return LocationState(
      selectedDistrict: initial,
      latitude: initial.lat,
      longitude: initial.lng,
      isPinned: false,
    );
  }

  void pinGpsMock() {
    state = state.copyWith(
      latitude: 34.1989,
      longitude: 72.0412,
      isPinned: true,
    );
  }

  void selectDistrict(DistrictOption district) {
    state = LocationState(
      selectedDistrict: district,
      latitude: district.lat,
      longitude: district.lng,
      isPinned: true,
    );
  }
}

final locationProvider = NotifierProvider<LocationNotifier, LocationState>(
  LocationNotifier.new,
);

class HomeState {
  const HomeState({
    this.viewMode = HomeViewMode.data,
    this.lastUpdatedLabel = 'آخری اپ ڈیٹ: ۲ گھنٹے پہلے',
  });

  final HomeViewMode viewMode;
  final String lastUpdatedLabel;

  HomeState copyWith({
    HomeViewMode? viewMode,
    String? lastUpdatedLabel,
  }) {
    return HomeState(
      viewMode: viewMode ?? this.viewMode,
      lastUpdatedLabel: lastUpdatedLabel ?? this.lastUpdatedLabel,
    );
  }
}

class HomeNotifier extends Notifier<HomeState> {
  @override
  HomeState build() => const HomeState();

  void setViewMode(HomeViewMode mode) {
    state = state.copyWith(viewMode: mode);
  }

  Future<void> refreshWeather() async {
    state = state.copyWith(viewMode: HomeViewMode.loading);
    await Future<void>.delayed(const Duration(seconds: 1));
    state = state.copyWith(
      viewMode: HomeViewMode.data,
      lastUpdatedLabel: 'آخری اپ ڈیٹ: ابھی',
    );
  }
}

final homeProvider = NotifierProvider<HomeNotifier, HomeState>(
  HomeNotifier.new,
);

class CropsNotifier extends Notifier<List<CropItem>> {
  int _nextId = 3;

  @override
  List<CropItem> build() => sampleCrops;

  void add(CropCatalogOption catalogItem, DateTime sowingDate) {
    final days = DateTime.now().difference(sowingDate).inDays.clamp(0, 365);
    final stageIndex = days < 15
        ? 0
        : days < 60
            ? 1
            : days < 100
                ? 2
                : 3;
    final progress = ((days / 130.0).clamp(0.08, 1.0)).toDouble();
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final dateLabel =
        '${sowingDate.day} ${months[sowingDate.month - 1]} ${sowingDate.year}';

    state = [
      ...state,
      CropItem(
        id: _nextId++,
        urduName: catalogItem.urduName,
        englishName: catalogItem.englishName,
        sownDateLabel: dateLabel,
        daysSinceSowing: days,
        stageIndex: stageIndex,
        progress: progress,
        icon: catalogItem.icon,
        milestones: defaultMilestones,
      ),
    ];
  }

  void advanceStage(int id) {
    state = [
      for (final item in state)
        if (item.id == id)
          item.copyWith(
            stageIndex: (item.stageIndex + 1) % 4,
            progress: (((item.stageIndex + 1) % 4 + 1) / 4.0),
          )
        else
          item,
    ];
  }

  void remove(int id) {
    state = state.where((c) => c.id != id).toList();
  }

  void restore(CropItem item) {
    if (state.any((c) => c.id == item.id)) return;
    state = [...state, item];
  }
}

final cropsProvider = NotifierProvider<CropsNotifier, List<CropItem>>(
  CropsNotifier.new,
);

class ProblemsNotifier extends Notifier<List<ProblemLogItem>> {
  int _nextId = 4;

  @override
  List<ProblemLogItem> build() => sampleProblems;

  void add({
    required ProblemCategoryOption category,
    required String cropUrdu,
    required String note,
  }) {
    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final dateLabel = '${now.day} ${months[now.month - 1]} ${now.year}';

    state = [
      ProblemLogItem(
        id: _nextId++,
        urduTitle: category.urduTitle,
        cropUrdu: cropUrdu,
        dateLabel: dateLabel,
        isSynced: false,
        icon: category.icon,
        accentColor: category.color,
        tempC: 34,
        humidityPct: 62,
        rainMm: 0,
        windKmh: 12,
        note: note.trim().isEmpty ? null : note.trim(),
      ),
      ...state,
    ];
  }

  void remove(int id) {
    state = state.where((p) => p.id != id).toList();
  }

  void restore(ProblemLogItem item) {
    if (state.any((p) => p.id == item.id)) return;
    state = [item, ...state];
  }

  void syncAllPending() {
    state = [
      for (final p in state) p.isSynced ? p : p.copyWith(isSynced: true),
    ];
  }
}

final problemsProvider =
    NotifierProvider<ProblemsNotifier, List<ProblemLogItem>>(
  ProblemsNotifier.new,
);

class SettingsState {
  const SettingsState({
    this.notificationsEnabled = true,
    this.darkModeEnabled = false,
    this.linkedContact,
  });

  final bool notificationsEnabled;
  final bool darkModeEnabled;
  final String? linkedContact;

  ThemeMode get themeMode =>
      darkModeEnabled ? ThemeMode.dark : ThemeMode.light;

  SettingsState copyWith({
    bool? notificationsEnabled,
    bool? darkModeEnabled,
    String? linkedContact,
  }) {
    return SettingsState(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      linkedContact: linkedContact ?? this.linkedContact,
    );
  }
}

class SettingsNotifier extends Notifier<SettingsState> {
  @override
  SettingsState build() => const SettingsState();

  void toggleNotifications(bool value) {
    state = state.copyWith(notificationsEnabled: value);
  }

  void toggleDarkMode(bool value) {
    state = state.copyWith(darkModeEnabled: value);
  }

  void linkAccount(String contact) {
    state = state.copyWith(linkedContact: contact.trim());
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, SettingsState>(
  SettingsNotifier.new,
);
