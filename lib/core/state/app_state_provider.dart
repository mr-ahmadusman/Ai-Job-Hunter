import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cv_profile.dart';
import '../models/user_profile.dart';

/// Holds the current user profile, checklist completion flags, and CV file.
final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
  return UserProfileNotifier();
});

class UserProfileNotifier extends StateNotifier<UserProfile> {
  UserProfileNotifier() : super(const UserProfile());

  void updateAuthInfo({String? name, required String email}) {
    state = state.copyWith(
      name: (name != null && name.trim().isNotEmpty) ? name.trim() : state.name,
      email: email.trim().isNotEmpty ? email.trim() : state.email,
    );
  }

  void updateProfileDetails({
    required String name,
    required String email,
    required String phone,
    required String country,
    required String yearsExperience,
  }) {
    state = state.copyWith(
      name: name.trim().isNotEmpty ? name.trim() : state.name,
      email: email.trim().isNotEmpty ? email.trim() : state.email,
      phone: phone.trim().isNotEmpty ? phone.trim() : state.phone,
      country: country,
      yearsExperience: yearsExperience,
      profileCompleted: true,
    );
  }

  void setAvatar(String path) {
    state = state.copyWith(avatarPath: path);
  }

  void setCvFile({required String fileName, String? filePath}) {
    state = state.copyWith(
      cvFileName: fileName,
      cvFilePath: filePath,
      cvUploaded: true,
    );
  }

  void markJobsStarted() {
    state = state.copyWith(jobsStarted: true);
  }
}

/// Parsed CV preview data displayed on Screen 08.
final cvProfileProvider = Provider<CvProfile>((ref) => CvProfile.sample);

/// Remembers the email used in the Forgot Password / OTP flow.
final resetEmailProvider = StateProvider<String>((ref) => 'jane@example.com');
