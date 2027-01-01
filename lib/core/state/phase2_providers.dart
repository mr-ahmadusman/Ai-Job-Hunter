import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/job_hunter_repository.dart';
import '../models/ai_engine.dart';
import '../models/filter_preferences.dart';
import '../models/job_match.dart';

/// Repository provider — swap [MockJobHunterRepository] for a REST API
/// implementation later without touching screens.
final jobHunterRepositoryProvider = Provider<JobHunterRepository>(
  (ref) => const MockJobHunterRepository(),
);

/// Controls the active tab index in [HomeShellScreen] (0=Home, 1=Filter, 2=Jobs, 3=Activity, 4=Profile).
final activeTabProvider = StateProvider<int>((ref) => 0);

/// Active managed AI engine selected on Screen 11.
final aiEngineProvider = StateProvider<AiEngineId>((ref) => AiEngineId.auto);

/// Currently selected job ID for Screen 13 / Screen 15.
final selectedJobIdProvider = StateProvider<String>(
  (ref) => 'job_northstar_senior',
);

/// Holds live search & scan filter preferences (Screen 10).
final filterPreferencesProvider =
    StateNotifierProvider<FilterPreferencesNotifier, FilterPreferences>((ref) {
  return FilterPreferencesNotifier();
});

class FilterPreferencesNotifier extends StateNotifier<FilterPreferences> {
  FilterPreferencesNotifier() : super(const FilterPreferences());

  void toggleJobType(String type) {
    final next = Set<String>.from(state.jobTypes);
    if (!next.remove(type)) next.add(type);
    state = state.copyWith(jobTypes: next);
  }

  void toggleWorkType(String type) {
    final next = Set<String>.from(state.workTypes);
    if (!next.remove(type)) next.add(type);
    state = state.copyWith(workTypes: next);
  }

  void toggleCountry(String country) {
    final next = Set<String>.from(state.countries);
    if (!next.remove(country)) next.add(country);
    state = state.copyWith(countries: next);
  }

  void addKeyword(String keyword) {
    final trimmed = keyword.trim();
    if (trimmed.isEmpty || state.keywords.contains(trimmed)) return;
    state = state.copyWith(keywords: [...state.keywords, trimmed]);
  }

  void removeKeyword(String keyword) {
    state = state.copyWith(
      keywords: state.keywords.where((k) => k != keyword).toList(),
    );
  }

  void addExclude(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || state.excludes.contains(trimmed)) return;
    state = state.copyWith(excludes: [...state.excludes, trimmed]);
  }

  void removeExclude(String value) {
    state = state.copyWith(
      excludes: state.excludes.where((k) => k != value).toList(),
    );
  }

  void setTitleOnly(bool value) => state = state.copyWith(titleOnly: value);

  void setOpenTo(String value) => state = state.copyWith(openTo: value);

  void setVisaSponsorship(bool value) =>
      state = state.copyWith(visaSponsorship: value);

  void setSearchGoogleToo(bool value) =>
      state = state.copyWith(searchGoogleToo: value);

  void incrementMaxAge() {
    if (state.maxAgeDays < 60) {
      state = state.copyWith(maxAgeDays: state.maxAgeDays + 1);
    }
  }

  void decrementMaxAge() {
    if (state.maxAgeDays > 1) {
      state = state.copyWith(maxAgeDays: state.maxAgeDays - 1);
    }
  }
}

/// Manages discovered job matches and workflow status updates.
final jobsProvider =
    StateNotifierProvider<JobsNotifier, List<JobMatch>>((ref) {
  return JobsNotifier(ref.watch(jobHunterRepositoryProvider));
});

class JobsNotifier extends StateNotifier<List<JobMatch>> {
  JobsNotifier(JobHunterRepository repo) : super(repo.fetchInitialJobs());

  void updateStatus(String jobId, JobMatchStatus status) {
    state = [
      for (final job in state)
        if (job.id == jobId) job.copyWith(status: status) else job,
    ];
  }

  JobMatch addCustomJob({
    required String company,
    required String title,
    required String url,
    required String description,
  }) {
    final custom = JobMatch(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      company: company.trim().isEmpty ? 'Custom Company' : company.trim(),
      role: title.trim().isEmpty ? 'Custom Role' : title.trim(),
      location: 'Remote',
      workMode: 'Remote',
      salary: 'Competitive',
      type: 'Full-time',
      level: 'Senior',
      postedAgo: 'Just now',
      email: 'careers@${company.trim().toLowerCase().replaceAll(' ', '')}.example',
      source: 'Manual entry',
      url: url.trim(),
      tags: const ['C#', '.NET 8', 'Azure', 'SQL'],
      description: description.trim(),
      status: JobMatchStatus.readyToDraft,
      matchStrength: MatchStrength.strong,
      coverLetter:
          "Dear ${company.trim().isEmpty ? 'Hiring Team' : '${company.trim()} Team'},\n\nI'm excited to apply for the ${title.trim().isEmpty ? 'open' : title.trim()} role. Over six years, I've delivered ASP.NET Core APIs, React workflows, and Azure cloud services for distributed teams.\n\nI'd welcome the opportunity to discuss how my background aligns with your goals.\n\nBest,\nJane Doe",
      emailBody:
          "Hello, I'd like to apply for the ${title.trim().isEmpty ? 'role' : title.trim()} position. My tailored CV is attached.",
    );
    state = [custom, ...state];
    return custom;
  }
}

/// Convenience provider returning the currently selected [JobMatch].
final selectedJobProvider = Provider<JobMatch>((ref) {
  final id = ref.watch(selectedJobIdProvider);
  final jobs = ref.watch(jobsProvider);
  return jobs.firstWhere(
    (j) => j.id == id,
    orElse: () => jobs.first,
  );
});

/// Search query & active filter pill on Screen 12 (Job Matches List).
final jobSearchQueryProvider = StateProvider<String>((ref) => '');
final jobFilterChipProvider = StateProvider<String>((ref) => 'All matches');
