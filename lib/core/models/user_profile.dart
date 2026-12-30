import 'package:flutter/foundation.dart';

/// User profile information collected during onboarding/auth and setup.
@immutable
class UserProfile {
  const UserProfile({
    this.name = 'Jane Doe',
    this.email = 'jane@example.com',
    this.phone = '+1 (416) 555-0142',
    this.country = 'Canada',
    this.yearsExperience = '6 years',
    this.avatarPath,
    this.cvFileName,
    this.cvFilePath,
    this.profileCompleted = false,
    this.cvUploaded = false,
    this.jobsStarted = false,
  });

  final String name;
  final String email;
  final String phone;
  final String country;
  final String yearsExperience;
  final String? avatarPath;
  final String? cvFileName;
  final String? cvFilePath;
  final bool profileCompleted;
  final bool cvUploaded;
  final bool jobsStarted;

  int get completedChecklistCount =>
      (profileCompleted ? 1 : 0) +
      (cvUploaded ? 1 : 0) +
      (jobsStarted ? 1 : 0);

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? country,
    String? yearsExperience,
    String? avatarPath,
    String? cvFileName,
    String? cvFilePath,
    bool? profileCompleted,
    bool? cvUploaded,
    bool? jobsStarted,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      country: country ?? this.country,
      yearsExperience: yearsExperience ?? this.yearsExperience,
      avatarPath: avatarPath ?? this.avatarPath,
      cvFileName: cvFileName ?? this.cvFileName,
      cvFilePath: cvFilePath ?? this.cvFilePath,
      profileCompleted: profileCompleted ?? this.profileCompleted,
      cvUploaded: cvUploaded ?? this.cvUploaded,
      jobsStarted: jobsStarted ?? this.jobsStarted,
    );
  }
}
