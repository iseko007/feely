import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChildReportsRecord extends FirestoreRecord {
  ChildReportsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "childRef" field.
  DocumentReference? _childRef;
  DocumentReference? get childRef => _childRef;
  bool hasChildRef() => _childRef != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "moodScore" field.
  int? _moodScore;
  int get moodScore => _moodScore ?? 0;
  bool hasMoodScore() => _moodScore != null;

  // "subtype" field.
  String? _subtype;
  String get subtype => _subtype ?? '';
  bool hasSubtype() => _subtype != null;

  void _initializeFields() {
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _childRef = snapshotData['childRef'] as DocumentReference?;
    _type = snapshotData['type'] as String?;
    _moodScore = castToType<int>(snapshotData['moodScore']);
    _subtype = snapshotData['subtype'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('childReports');

  static Stream<ChildReportsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChildReportsRecord.fromSnapshot(s));

  static Future<ChildReportsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChildReportsRecord.fromSnapshot(s));

  static ChildReportsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChildReportsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChildReportsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChildReportsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChildReportsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChildReportsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChildReportsRecordData({
  DateTime? dateCreated,
  DocumentReference? childRef,
  String? type,
  int? moodScore,
  String? subtype,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'childRef': childRef,
      'type': type,
      'moodScore': moodScore,
      'subtype': subtype,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChildReportsRecordDocumentEquality
    implements Equality<ChildReportsRecord> {
  const ChildReportsRecordDocumentEquality();

  @override
  bool equals(ChildReportsRecord? e1, ChildReportsRecord? e2) {
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.childRef == e2?.childRef &&
        e1?.type == e2?.type &&
        e1?.moodScore == e2?.moodScore &&
        e1?.subtype == e2?.subtype;
  }

  @override
  int hash(ChildReportsRecord? e) => const ListEquality()
      .hash([e?.dateCreated, e?.childRef, e?.type, e?.moodScore, e?.subtype]);

  @override
  bool isValidKey(Object? o) => o is ChildReportsRecord;
}
