import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ParentTipsRecord extends FirestoreRecord {
  ParentTipsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "quote" field.
  String? _quote;
  String get quote => _quote ?? '';
  bool hasQuote() => _quote != null;

  // "day" field.
  int? _day;
  int get day => _day ?? 0;
  bool hasDay() => _day != null;

  void _initializeFields() {
    _quote = snapshotData['quote'] as String?;
    _day = castToType<int>(snapshotData['day']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('parent_tips');

  static Stream<ParentTipsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ParentTipsRecord.fromSnapshot(s));

  static Future<ParentTipsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ParentTipsRecord.fromSnapshot(s));

  static ParentTipsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ParentTipsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ParentTipsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ParentTipsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ParentTipsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ParentTipsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createParentTipsRecordData({
  String? quote,
  int? day,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'quote': quote,
      'day': day,
    }.withoutNulls,
  );

  return firestoreData;
}

class ParentTipsRecordDocumentEquality implements Equality<ParentTipsRecord> {
  const ParentTipsRecordDocumentEquality();

  @override
  bool equals(ParentTipsRecord? e1, ParentTipsRecord? e2) {
    return e1?.quote == e2?.quote && e1?.day == e2?.day;
  }

  @override
  int hash(ParentTipsRecord? e) =>
      const ListEquality().hash([e?.quote, e?.day]);

  @override
  bool isValidKey(Object? o) => o is ParentTipsRecord;
}
