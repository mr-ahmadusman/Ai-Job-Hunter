import 'package:flutter/foundation.dart';

/// User-configured job search & scan preferences (Screen 10).
@immutable
class FilterPreferences {
  const FilterPreferences({
    this.jobTypes = const {'Full-time', 'Contract'},
    this.keywords = const ['.NET', 'C#', 'Azure'],
    this.titleOnly = false,
    this.excludes = const ['Intern', 'Junior'],
    this.workTypes = const {'Remote'},
    this.openTo = 'Worldwide',
    this.countries = const {'Pakistan', 'South Asia'},
    this.visaSponsorship = false,
    this.maxAgeDays = 7,
    this.searchGoogleToo = false,
  });

  final Set<String> jobTypes;
  final List<String> keywords;
  final bool titleOnly;
  final List<String> excludes;
  final Set<String> workTypes;
  final String openTo;
  final Set<String> countries;
  final bool visaSponsorship;
  final int maxAgeDays;
  final bool searchGoogleToo;

  FilterPreferences copyWith({
    Set<String>? jobTypes,
    List<String>? keywords,
    bool? titleOnly,
    List<String>? excludes,
    Set<String>? workTypes,
    String? openTo,
    Set<String>? countries,
    bool? visaSponsorship,
    int? maxAgeDays,
    bool? searchGoogleToo,
  }) {
    return FilterPreferences(
      jobTypes: jobTypes ?? this.jobTypes,
      keywords: keywords ?? this.keywords,
      titleOnly: titleOnly ?? this.titleOnly,
      excludes: excludes ?? this.excludes,
      workTypes: workTypes ?? this.workTypes,
      openTo: openTo ?? this.openTo,
      countries: countries ?? this.countries,
      visaSponsorship: visaSponsorship ?? this.visaSponsorship,
      maxAgeDays: maxAgeDays ?? this.maxAgeDays,
      searchGoogleToo: searchGoogleToo ?? this.searchGoogleToo,
    );
  }
}
