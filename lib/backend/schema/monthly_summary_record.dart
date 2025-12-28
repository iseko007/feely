import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MonthlySummaryRecord extends FirestoreRecord {
  MonthlySummaryRecord._(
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

  // "monthStart" field.
  DateTime? _monthStart;
  DateTime? get monthStart => _monthStart;
  bool hasMonthStart() => _monthStart != null;

  // "subtype" field.
  String? _subtype;
  String get subtype => _subtype ?? '';
  bool hasSubtype() => _subtype != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _average = castToType<double>(snapshotData['average']);
    _count = castToType<int>(snapshotData['count']);
    _type = snapshotData['type'] as String?;
    _monthStart = snapshotData['monthStart'] as DateTime?;
    _subtype = snapshotData['subtype'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('monthly_summary')
          : FirebaseFirestore.instance.collectionGroup('monthly_summary');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('monthly_summary').doc(id);

  static Stream<MonthlySummaryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MonthlySummaryRecord.fromSnapshot(s));

  static Future<MonthlySummaryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MonthlySummaryRecord.fromSnapshot(s));

  static MonthlySummaryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MonthlySummaryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MonthlySummaryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MonthlySummaryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MonthlySummaryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MonthlySummaryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMonthlySummaryRecordData({
  double? average,
  int? count,
  String? type,
  DateTime? monthStart,
  String? subtype,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'average': average,
      'count': count,
      'type': type,
      'monthStart': monthStart,
      'subtype': subtype,
    }.withoutNulls,
  );

  return firestoreData;
}

class MonthlySummaryRecordDocumentEquality
    implements Equality<MonthlySummaryRecord> {
  const MonthlySummaryRecordDocumentEquality();

  @override
  bool equals(MonthlySummaryRecord? e1, MonthlySummaryRecord? e2) {
    return e1?.average == e2?.average &&
        e1?.count == e2?.count &&
        e1?.type == e2?.type &&
        e1?.monthStart == e2?.monthStart &&
        e1?.subtype == e2?.subtype;
  }

  @override
  int hash(MonthlySummaryRecord? e) => const ListEquality()
      .hash([e?.average, e?.count, e?.type, e?.monthStart, e?.subtype]);

  @override
  bool isValidKey(Object? o) => o is MonthlySummaryRecord;
}
