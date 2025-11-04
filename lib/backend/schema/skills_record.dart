import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// CBT/DBT skills Catalog
class SkillsRecord extends FirestoreRecord {
  SkillsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "modality" field.
  String? _modality;
  String get modality => _modality ?? '';
  bool hasModality() => _modality != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "steps" field.
  String? _steps;
  String get steps => _steps ?? '';
  bool hasSteps() => _steps != null;

  // "why_text" field.
  String? _whyText;
  String get whyText => _whyText ?? '';
  bool hasWhyText() => _whyText != null;

  // "helps_with" field.
  String? _helpsWith;
  String get helpsWith => _helpsWith ?? '';
  bool hasHelpsWith() => _helpsWith != null;

  // "feelings_map" field.
  String? _feelingsMap;
  String get feelingsMap => _feelingsMap ?? '';
  bool hasFeelingsMap() => _feelingsMap != null;

  // "keywords" field.
  String? _keywords;
  String get keywords => _keywords ?? '';
  bool hasKeywords() => _keywords != null;

  // "icon_name" field.
  String? _iconName;
  String get iconName => _iconName ?? '';
  bool hasIconName() => _iconName != null;

  // "is_active" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _modality = snapshotData['modality'] as String?;
    _category = snapshotData['category'] as String?;
    _steps = snapshotData['steps'] as String?;
    _whyText = snapshotData['why_text'] as String?;
    _helpsWith = snapshotData['helps_with'] as String?;
    _feelingsMap = snapshotData['feelings_map'] as String?;
    _keywords = snapshotData['keywords'] as String?;
    _iconName = snapshotData['icon_name'] as String?;
    _isActive = snapshotData['is_active'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('skills');

  static Stream<SkillsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SkillsRecord.fromSnapshot(s));

  static Future<SkillsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SkillsRecord.fromSnapshot(s));

  static SkillsRecord fromSnapshot(DocumentSnapshot snapshot) => SkillsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SkillsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SkillsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SkillsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SkillsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSkillsRecordData({
  String? title,
  String? modality,
  String? category,
  String? steps,
  String? whyText,
  String? helpsWith,
  String? feelingsMap,
  String? keywords,
  String? iconName,
  bool? isActive,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'modality': modality,
      'category': category,
      'steps': steps,
      'why_text': whyText,
      'helps_with': helpsWith,
      'feelings_map': feelingsMap,
      'keywords': keywords,
      'icon_name': iconName,
      'is_active': isActive,
    }.withoutNulls,
  );

  return firestoreData;
}

class SkillsRecordDocumentEquality implements Equality<SkillsRecord> {
  const SkillsRecordDocumentEquality();

  @override
  bool equals(SkillsRecord? e1, SkillsRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.modality == e2?.modality &&
        e1?.category == e2?.category &&
        e1?.steps == e2?.steps &&
        e1?.whyText == e2?.whyText &&
        e1?.helpsWith == e2?.helpsWith &&
        e1?.feelingsMap == e2?.feelingsMap &&
        e1?.keywords == e2?.keywords &&
        e1?.iconName == e2?.iconName &&
        e1?.isActive == e2?.isActive;
  }

  @override
  int hash(SkillsRecord? e) => const ListEquality().hash([
        e?.title,
        e?.modality,
        e?.category,
        e?.steps,
        e?.whyText,
        e?.helpsWith,
        e?.feelingsMap,
        e?.keywords,
        e?.iconName,
        e?.isActive
      ]);

  @override
  bool isValidKey(Object? o) => o is SkillsRecord;
}
