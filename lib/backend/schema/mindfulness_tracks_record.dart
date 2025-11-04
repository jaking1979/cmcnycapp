import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MindfulnessTracksRecord extends FirestoreRecord {
  MindfulnessTracksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "duration" field.
  int? _duration;
  int get duration => _duration ?? 0;
  bool hasDuration() => _duration != null;

  // "media_type" field.
  String? _mediaType;
  String get mediaType => _mediaType ?? '';
  bool hasMediaType() => _mediaType != null;

  // "media_source" field.
  String? _mediaSource;
  String get mediaSource => _mediaSource ?? '';
  bool hasMediaSource() => _mediaSource != null;

  // "media_url" field.
  String? _mediaUrl;
  String get mediaUrl => _mediaUrl ?? '';
  bool hasMediaUrl() => _mediaUrl != null;

  // "thumbnail_url" field.
  String? _thumbnailUrl;
  String get thumbnailUrl => _thumbnailUrl ?? '';
  bool hasThumbnailUrl() => _thumbnailUrl != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _category = snapshotData['category'] as String?;
    _duration = castToType<int>(snapshotData['duration']);
    _mediaType = snapshotData['media_type'] as String?;
    _mediaSource = snapshotData['media_source'] as String?;
    _mediaUrl = snapshotData['media_url'] as String?;
    _thumbnailUrl = snapshotData['thumbnail_url'] as String?;
    _description = snapshotData['description'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('mindfulness_tracks');

  static Stream<MindfulnessTracksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MindfulnessTracksRecord.fromSnapshot(s));

  static Future<MindfulnessTracksRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => MindfulnessTracksRecord.fromSnapshot(s));

  static MindfulnessTracksRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MindfulnessTracksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MindfulnessTracksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MindfulnessTracksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MindfulnessTracksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MindfulnessTracksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMindfulnessTracksRecordData({
  String? title,
  String? category,
  int? duration,
  String? mediaType,
  String? mediaSource,
  String? mediaUrl,
  String? thumbnailUrl,
  String? description,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'category': category,
      'duration': duration,
      'media_type': mediaType,
      'media_source': mediaSource,
      'media_url': mediaUrl,
      'thumbnail_url': thumbnailUrl,
      'description': description,
    }.withoutNulls,
  );

  return firestoreData;
}

class MindfulnessTracksRecordDocumentEquality
    implements Equality<MindfulnessTracksRecord> {
  const MindfulnessTracksRecordDocumentEquality();

  @override
  bool equals(MindfulnessTracksRecord? e1, MindfulnessTracksRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.category == e2?.category &&
        e1?.duration == e2?.duration &&
        e1?.mediaType == e2?.mediaType &&
        e1?.mediaSource == e2?.mediaSource &&
        e1?.mediaUrl == e2?.mediaUrl &&
        e1?.thumbnailUrl == e2?.thumbnailUrl &&
        e1?.description == e2?.description;
  }

  @override
  int hash(MindfulnessTracksRecord? e) => const ListEquality().hash([
        e?.title,
        e?.category,
        e?.duration,
        e?.mediaType,
        e?.mediaSource,
        e?.mediaUrl,
        e?.thumbnailUrl,
        e?.description
      ]);

  @override
  bool isValidKey(Object? o) => o is MindfulnessTracksRecord;
}
