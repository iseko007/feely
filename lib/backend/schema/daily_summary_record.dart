import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DailySummaryRecord extends FirestoreRecord {
  DailySummaryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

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

  // "subtype" field.
  String? _subtype;
  String get subtype => _subtype ?? '';
  bool hasSubtype() => _subtype != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _date = snapshotData['date'] as DateTime?;
    _average = castToType<double>(snapshotData['average']);
    _count = castToType<int>(snapshotData['count']);
    _type = snapshotData['type'] as String?;
    _subtype = snapshotData['subtype'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('daily_summary')
          : FirebaseFirestore.instance.collectionGroup('daily_summary');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('daily_summary').doc(id);

  static Stream<DailySummaryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DailySummaryRecord.fromSnapshot(s));

  static Future<DailySummaryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DailySummaryRecord.fromSnapshot(s));

  static DailySummaryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DailySummaryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DailySummaryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DailySummaryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DailySummaryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DailySummaryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDailySummaryRecordData({
  DateTime? date,
  double? average,
  int? count,
  String? type,
  String? subtype,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'date': date,
      'average': average,
      'count': count,
      'type': type,
      'subtype': subtype,
    }.withoutNulls,
  );

  return firestoreData;
}

class DailySummaryRecordDocumentEquality
    implements Equality<DailySummaryRecord> {
  const DailySummaryRecordDocumentEquality();

  @override
  bool equals(DailySummaryRecord? e1, DailySummaryRecord? e2) {
    return e1?.date == e2?.date &&
        e1?.average == e2?.average &&
        e1?.count == e2?.count &&
        e1?.type == e2?.type &&
        e1?.subtype == e2?.subtype;
  }

  @override
  int hash(DailySummaryRecord? e) => const ListEquality()
      .hash([e?.date, e?.average, e?.count, e?.type, e?.subtype]);

  @override
  bool isValidKey(Object? o) => o is DailySummaryRecord;
}
