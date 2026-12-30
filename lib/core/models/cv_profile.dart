import 'package:flutter/foundation.dart';

/// Parsed experience entry rendered on Screen 08 (CV Profile Preview).
@immutable
class CvExperienceItem {
  const CvExperienceItem({
    required this.role,
    required this.company,
    required this.period,
    required this.summary,
  });

  final String role;
  final String company;
  final String period;
  final String summary;
}

/// Parsed CV preview data shown on Screen 08.
@immutable
class CvProfile {
  const CvProfile({
    required this.headline,
    required this.experiences,
    required this.skills,
    required this.education,
  });

  final String headline;
  final List<CvExperienceItem> experiences;
  final List<String> skills;
  final String education;

  static const sample = CvProfile(
    headline: 'Full-Stack .NET Developer',
    experiences: [
      CvExperienceItem(
        role: 'Senior Full-Stack Developer',
        company: 'Northstar Labs',
        period: '2022–Present',
        summary: 'Builds .NET APIs and React tools on Azure.',
      ),
      CvExperienceItem(
        role: '.NET Developer',
        company: 'Maple Systems',
        period: '2019–2022',
        summary: 'Built internal web apps and SQL reporting.',
      ),
    ],
    skills: ['C#', '.NET 8', 'Azure', 'React', 'SQL'],
    education: 'BSc, Computer Science · University of Toronto',
  );
}
