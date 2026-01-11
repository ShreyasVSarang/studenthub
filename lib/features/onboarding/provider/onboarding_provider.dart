import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider
final onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>(
  (ref) => OnboardingNotifier(),
);

/// Notifier
class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(OnboardingState.initial());

  /// STEP 1 — Identity
  void setIdentity({
    required String fullName,
    String? username,
  }) {
    state = state.copyWith(
      fullName: fullName,
      username: username,
    );
  }

  /// STEP 2 — Expertise
  void setExpertise({
    required String field,
    required List<String> skills,
    String? proof,
  }) {
    state = state.copyWith(
      field: field,
      skills: skills,
      proof: proof,
      onboardingCompleted: true,
    );
  }

  /// EDIT PROFILE (post-onboarding)
  void updateProfile({
    required String fullName,
    required String field,
    required List<String> skills,
    String? proof,
  }) {
    state = state.copyWith(
      fullName: fullName,
      field: field,
      skills: skills,
      proof: proof,
    );
  }

  /// Reset (for logout / testing)
  void reset() {
    state = OnboardingState.initial();
  }
}

/// Immutable State
class OnboardingState {
  final String? fullName;
  final String? username;

  final String? field;
  final List<String> skills;
  final String? proof;

  final bool onboardingCompleted;

  const OnboardingState({
    required this.fullName,
    required this.username,
    required this.field,
    required this.skills,
    required this.proof,
    required this.onboardingCompleted,
  });

  /// Initial empty state
  factory OnboardingState.initial() {
    return const OnboardingState(
      fullName: null,
      username: null,
      field: null,
      skills: [],
      proof: null,
      onboardingCompleted: false,
    );
  }

  /// CopyWith (single source of truth)
  OnboardingState copyWith({
    String? fullName,
    String? username,
    String? field,
    List<String>? skills,
    String? proof,
    bool? onboardingCompleted,
  }) {
    return OnboardingState(
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      field: field ?? this.field,
      skills: skills ?? this.skills,
      proof: proof ?? this.proof,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}
