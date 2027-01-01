import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// App-level settings and run limits (Screen 20).
/// No API key fields or external account credentials.
@immutable
class SettingsLimitsState {
  const SettingsLimitsState({
    this.minFitScore = 60,
    this.maxDraftsPerRun = 3,
    this.maxDraftsPerDay = 20,
    this.maxAiCalls = 8,
    this.skipYears = 8,
    this.autoRunEvery30Min = true,
    this.soundsEnabled = true,
    this.anonymousStats = true,
  });

  final int minFitScore;
  final int maxDraftsPerRun;
  final int maxDraftsPerDay;
  final int maxAiCalls;
  final int skipYears;
  final bool autoRunEvery30Min;
  final bool soundsEnabled;
  final bool anonymousStats;

  SettingsLimitsState copyWith({
    int? minFitScore,
    int? maxDraftsPerRun,
    int? maxDraftsPerDay,
    int? maxAiCalls,
    int? skipYears,
    bool? autoRunEvery30Min,
    bool? soundsEnabled,
    bool? anonymousStats,
  }) {
    return SettingsLimitsState(
      minFitScore: minFitScore ?? this.minFitScore,
      maxDraftsPerRun: maxDraftsPerRun ?? this.maxDraftsPerRun,
      maxDraftsPerDay: maxDraftsPerDay ?? this.maxDraftsPerDay,
      maxAiCalls: maxAiCalls ?? this.maxAiCalls,
      skipYears: skipYears ?? this.skipYears,
      autoRunEvery30Min: autoRunEvery30Min ?? this.autoRunEvery30Min,
      soundsEnabled: soundsEnabled ?? this.soundsEnabled,
      anonymousStats: anonymousStats ?? this.anonymousStats,
    );
  }
}

final settingsLimitsProvider =
    StateNotifierProvider<SettingsLimitsNotifier, SettingsLimitsState>((ref) {
  return SettingsLimitsNotifier();
});

class SettingsLimitsNotifier extends StateNotifier<SettingsLimitsState> {
  SettingsLimitsNotifier() : super(const SettingsLimitsState());

  void setMinFitScore(int v) =>
      state = state.copyWith(minFitScore: v.clamp(20, 95));
  void setMaxDraftsPerRun(int v) =>
      state = state.copyWith(maxDraftsPerRun: v.clamp(1, 15));
  void setMaxDraftsPerDay(int v) =>
      state = state.copyWith(maxDraftsPerDay: v.clamp(1, 100));
  void setMaxAiCalls(int v) =>
      state = state.copyWith(maxAiCalls: v.clamp(1, 40));
  void setSkipYears(int v) => state = state.copyWith(skipYears: v.clamp(1, 20));
  void setAutoRun(bool v) => state = state.copyWith(autoRunEvery30Min: v);
  void setSounds(bool v) => state = state.copyWith(soundsEnabled: v);
  void setAnonymousStats(bool v) => state = state.copyWith(anonymousStats: v);
}

/// Live activity entry shown on Screen 16.
@immutable
class ActivityLogEntry {
  const ActivityLogEntry({
    required this.title,
    required this.subtitle,
    required this.isLive,
  });

  final String title;
  final String subtitle;
  final bool isLive;
}

/// Source scan row shown on Screen 16.
@immutable
class SourceScanStatus {
  const SourceScanStatus({
    required this.name,
    required this.status,
    required this.matches,
  });

  final String name;
  final String status;
  final int matches;
}

@immutable
class ActivityWorkspaceState {
  const ActivityWorkspaceState({
    required this.isScanning,
    required this.logs,
    required this.sources,
    required this.generatedPdfs,
  });

  final bool isScanning;
  final List<ActivityLogEntry> logs;
  final List<SourceScanStatus> sources;
  final List<String> generatedPdfs;

  ActivityWorkspaceState copyWith({
    bool? isScanning,
    List<ActivityLogEntry>? logs,
    List<SourceScanStatus>? sources,
    List<String>? generatedPdfs,
  }) {
    return ActivityWorkspaceState(
      isScanning: isScanning ?? this.isScanning,
      logs: logs ?? this.logs,
      sources: sources ?? this.sources,
      generatedPdfs: generatedPdfs ?? this.generatedPdfs,
    );
  }

  static const initial = ActivityWorkspaceState(
    isScanning: true,
    logs: [
      ActivityLogEntry(
        title: 'Scan in progress',
        subtitle: '14 of 19 sites checked · Now',
        isLive: true,
      ),
      ActivityLogEntry(
        title: '12 matches found',
        subtitle: 'Remote .NET search · 2 min ago',
        isLive: false,
      ),
      ActivityLogEntry(
        title: 'Profile ready',
        subtitle: "Jane Doe's CV parsed · 8 min ago",
        isLive: false,
      ),
    ],
    sources: [
      SourceScanStatus(name: 'Remotive', status: 'Done', matches: 3),
      SourceScanStatus(name: 'WeWorkRemotely', status: 'Done', matches: 2),
      SourceScanStatus(name: 'Wellfound', status: 'Done', matches: 2),
      SourceScanStatus(name: 'Northstar Labs', status: 'Scanning', matches: 2),
      SourceScanStatus(name: 'Maple Systems', status: 'Done', matches: 1),
      SourceScanStatus(name: 'Orbit Commerce', status: 'Done', matches: 2),
    ],
    generatedPdfs: [
      'Jane_Doe_Northstar_CV.pdf',
      'Jane_Doe_Maple_CV.pdf',
    ],
  );
}

final activityWorkspaceProvider =
    StateNotifierProvider<ActivityWorkspaceNotifier, ActivityWorkspaceState>(
  (ref) => ActivityWorkspaceNotifier(),
);

class ActivityWorkspaceNotifier extends StateNotifier<ActivityWorkspaceState> {
  ActivityWorkspaceNotifier() : super(ActivityWorkspaceState.initial);

  void stopScan() {
    state = state.copyWith(isScanning: false);
  }

  void restartScan() {
    state = ActivityWorkspaceState.initial;
  }

  void clearLog() {
    state = state.copyWith(
      isScanning: false,
      logs: const [],
      generatedPdfs: const [],
    );
  }
}
