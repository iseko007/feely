import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChildrenQuotesRecord extends FirestoreRecord {
  ChildrenQuotesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "author" field.
  String? _author;
  String get author => _author ?? '';
  bool hasAuthor() => _author != null;

  // "day" field.
  int? _day;
  int get day => _day ?? 0;
  bool hasDay() => _day != null;

  // "quote" field.
  String? _quote;
  String get quote => _quote ?? '';
  bool hasQuote() => _quote != null;

  void _initializeFields() {
    _author = snapshotData['author'] as String?;
    _day = castToType<int>(snapshotData['day']);
    _quote = snapshotData['quote'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('children_quotes');

  static Stream<ChildrenQuotesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChildrenQuotesRecord.fromSnapshot(s));

  static Future<ChildrenQuotesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChildrenQuotesRecord.fromSnapshot(s));

  static ChildrenQuotesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChildrenQuotesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChildrenQuotesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChildrenQuotesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChildrenQuotesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChildrenQuotesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChildrenQuotesRecordData({
  String? author,
  int? day,
  String? quote,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'author': author,
      'day': day,
      'quote': quote,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChildrenQuotesRecordDocumentEquality
    implements Equality<ChildrenQuotesRecord> {
  const ChildrenQuotesRecordDocumentEquality();

  @override
  bool equals(ChildrenQuotesRecord? e1, ChildrenQuotesRecord? e2) {
    return e1?.author == e2?.author &&
        e1?.day == e2?.day &&
        e1?.quote == e2?.quote;
  }

  @override
  int hash(ChildrenQuotesRecord? e) =>
      const ListEquality().hash([e?.author, e?.day, e?.quote]);

  @override
  bool isValidKey(Object? o) => o is ChildrenQuotesRecord;
}
