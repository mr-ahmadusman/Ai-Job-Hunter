import 'package:flutter/foundation.dart';

/// Workflow status of a discovered job match.
enum JobMatchStatus {
  readyToDraft,
  applyOnSite,
  checked,
  applied,
  skipped;

  String get label => switch (this) {
        JobMatchStatus.readyToDraft => 'Ready to draft',
        JobMatchStatus.applyOnSite => 'Apply on site',
        JobMatchStatus.checked => 'Checked',
        JobMatchStatus.applied => 'Applied',
        JobMatchStatus.skipped => 'Skipped',
      };
}

/// Match quality indicator dot shown beside company names.
enum MatchStrength {
  strong,
  partial;

  String get label => switch (this) {
        MatchStrength.strong => 'Strong match',
        MatchStrength.partial => 'Partial match',
      };
}

/// Domain model representing a single job match from Job Hunter's scan.
@immutable
class JobMatch {
  const JobMatch({
    required this.id,
    required this.company,
    required this.role,
    required this.location,
    required this.workMode,
    required this.salary,
    required this.type,
    required this.level,
    required this.postedAgo,
    required this.email,
    required this.source,
    required this.url,
    required this.tags,
    required this.description,
    required this.status,
    required this.matchStrength,
    required this.coverLetter,
    required this.emailBody,
  });

  final String id;
  final String company;
  final String role;
  final String location;
  final String workMode;
  final String salary;
  final String type;
  final String level;
  final String postedAgo;
  final String email;
  final String source;
  final String url;
  final List<String> tags;
  final String description;
  final JobMatchStatus status;
  final MatchStrength matchStrength;
  final String coverLetter;
  final String emailBody;

  String get compactMeta => '$workMode · $location · $salary';

  JobMatch copyWith({
    JobMatchStatus? status,
    String? company,
    String? role,
    String? url,
    String? description,
  }) {
    return JobMatch(
      id: id,
      company: company ?? this.company,
      role: role ?? this.role,
      location: location,
      workMode: workMode,
      salary: salary,
      type: type,
      level: level,
      postedAgo: postedAgo,
      email: email,
      source: source,
      url: url ?? this.url,
      tags: tags,
      description: description ?? this.description,
      status: status ?? this.status,
      matchStrength: matchStrength,
      coverLetter: coverLetter,
      emailBody: emailBody,
    );
  }
}
