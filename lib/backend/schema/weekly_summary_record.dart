import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WeeklySummaryRecord extends FirestoreRecord {
  WeeklySummaryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "average" field.
  double? _average;
  double get average => _average ?? 0.0;
  bool hasAverage() => _average != null;

  // "count" field.
  int? _count;
  int get count => _count ?? 0;
  bool hasCount() => _count != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "startDate" field.
  DateTime? _startDate;
  DateTime? get startDate => _startDate;
  bool hasStartDate() => _startDate != null;

  // "endDate" field.
  DateTime? _endDate;
  DateTime? get endDate => _endDate;
  bool hasEndDate() => _endDate != null;

  // "subtype" field.
  String? _subtype;
  String get subtype => _subtype ?? '';
  bool hasSubtype() => _subtype != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _average = castToType<double>(snapshotData['average']);
    _count = castToType<int>(snapshotData['count']);
    _type = snapshotData['type'] as String?;
    _startDate = snapshotData['startDate'] as DateTime?;
    _endDate = snapshotData['endDate'] as DateTime?;
    _subtype = snapshotData['subtype'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('weekly_summary')
          : FirebaseFirestore.instance.collectionGroup('weekly_summary');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('weekly_summary').doc(id);

  static Stream<WeeklySummaryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => WeeklySummaryRecord.fromSnapshot(s));

  static Future<WeeklySummaryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => WeeklySummaryRecord.fromSnapshot(s));

  static WeeklySummaryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      WeeklySummaryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static WeeklySummaryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      WeeklySummaryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'WeeklySummaryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is WeeklySummaryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createWeeklySummaryRecordData({
  double? average,
  int? count,
  String? type,
  DateTime? startDate,
  DateTime? endDate,
  String? subtype,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'average': average,
      'count': count,
      'type': type,
      'startDate': startDate,
      'endDate': endDate,
      'subtype': subtype,
    }.withoutNulls,
  );

  return firestoreData;
}

class WeeklySummaryRecordDocumentEquality
    implements Equality<WeeklySummaryRecord> {
  const WeeklySummaryRecordDocumentEquality();

  @override
  bool equals(WeeklySummaryRecord? e1, WeeklySummaryRecord? e2) {
    return e1?.average == e2?.average &&
        e1?.count == e2?.count &&
        e1?.type == e2?.type &&
        e1?.startDate == e2?.startDate &&
        e1?.endDate == e2?.endDate &&
        e1?.subtype == e2?.subtype;
  }

  @override
  int hash(WeeklySummaryRecord? e) => const ListEquality().hash(
      [e?.average, e?.count, e?.type, e?.startDate, e?.endDate, e?.subtype]);

  @override
  bool isValidKey(Object? o) => o is WeeklySummaryRecord;
}
