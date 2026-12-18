import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../authentication/domain/entities/auth_entities.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';

enum PersonalGender { male, female, other }

/// Canonical ordered list of the 14 districts of Kerala.
const List<String> keralaDistricts = [
  'Thiruvananthapuram',
  'Kollam',
  'Pathanamthitta',
  'Alappuzha',
  'Kottayam',
  'Idukki',
  'Ernakulam',
  'Thrissur',
  'Palakkad',
  'Malappuram',
  'Kozhikode',
  'Wayanad',
  'Kannur',
  'Kasaragod',
];

const int _minAge = 11;
const int _maxAge = 20;
const int _defaultAge = 15;

@immutable
class PersonalSetupState {
  const PersonalSetupState({
    this.name = '',
    this.gender,
    this.age = _defaultAge,
    this.district,
  });

  final String name;
  final PersonalGender? gender;
  final int age;
  final String? district;

  bool get isValid =>
      name.trim().isNotEmpty && gender != null && district != null;

  PersonalSetupState copyWith({
    String? name,
    PersonalGender? gender,
    int? age,
    String? district,
  }) {
    return PersonalSetupState(
      name: name ?? this.name,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      district: district ?? this.district,
    );
  }
}

/// In-memory form-state notifier for "03 · Personal setup".
///
/// Resets whenever the authenticated account or signed-out state changes.
class PersonalSetupNotifier extends Notifier<PersonalSetupState> {
  @override
  PersonalSetupState build() {
    ref.watch(authControllerProvider.select((s) => s.accountId));
    ref.watch(
      authControllerProvider.select(
        (s) => s.status == AuthLifecycleStatus.signedOut,
      ),
    );
    return const PersonalSetupState();
  }

  void setName(String value) {
    state = state.copyWith(name: value);
  }

  void setGender(PersonalGender value) {
    state = state.copyWith(gender: value);
  }

  void setAge(int value) {
    state = state.copyWith(age: value.clamp(_minAge, _maxAge));
  }

  void setDistrict(String? value) {
    state = state.copyWith(district: value);
  }
}

final personalSetupProvider =
    NotifierProvider<PersonalSetupNotifier, PersonalSetupState>(
      PersonalSetupNotifier.new,
    );
