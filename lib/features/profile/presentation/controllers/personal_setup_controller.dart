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

const String syllabusKerala = 'kerala_scert';
const String syllabusTamilNadu = 'tamil_nadu_scert';
const List<int> availableClasses = [8, 9, 10, 11, 12];

@immutable
class PersonalSetupState {
  const PersonalSetupState({
    this.name = '',
    this.gender,
    this.age = _defaultAge,
    this.district,
    this.syllabus,
    this.classLevel,
  });

  final String name;
  final PersonalGender? gender;
  final int age;
  final String? district;
  final String? syllabus;
  final int? classLevel;

  bool get isValid =>
      name.trim().isNotEmpty && gender != null && district != null;

  bool get isAcademicValid => syllabus != null && classLevel != null;

  PersonalSetupState copyWith({
    String? name,
    PersonalGender? gender,
    int? age,
    String? district,
    String? syllabus,
    int? classLevel,
  }) {
    return PersonalSetupState(
      name: name ?? this.name,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      district: district ?? this.district,
      syllabus: syllabus ?? this.syllabus,
      classLevel: classLevel ?? this.classLevel,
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

  void setSyllabus(String value) {
    state = state.copyWith(syllabus: value);
  }

  void setClassLevel(int value) {
    state = state.copyWith(classLevel: value);
  }
}

final personalSetupProvider =
    NotifierProvider<PersonalSetupNotifier, PersonalSetupState>(
      PersonalSetupNotifier.new,
    );
