import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TransactionsRecord extends FirestoreRecord {
  TransactionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "amount" field.
  int? _amount;
  int get amount => _amount ?? 0;
  bool hasAmount() => _amount != null;

  // "transactionType" field.
  String? _transactionType;
  String get transactionType => _transactionType ?? '';
  bool hasTransactionType() => _transactionType != null;

  // "source" field.
  String? _source;
  String get source => _source ?? '';
  bool hasSource() => _source != null;

  // "rewardRef" field.
  DocumentReference? _rewardRef;
  DocumentReference? get rewardRef => _rewardRef;
  bool hasRewardRef() => _rewardRef != null;

  void _initializeFields() {
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _amount = castToType<int>(snapshotData['amount']);
    _transactionType = snapshotData['transactionType'] as String?;
    _source = snapshotData['source'] as String?;
    _rewardRef = snapshotData['rewardRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('transactions');

  static Stream<TransactionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TransactionsRecord.fromSnapshot(s));

  static Future<TransactionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TransactionsRecord.fromSnapshot(s));

  static TransactionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TransactionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TransactionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TransactionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TransactionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TransactionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTransactionsRecordData({
  DateTime? dateCreated,
  DocumentReference? userRef,
  int? amount,
  String? transactionType,
  String? source,
  DocumentReference? rewardRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'userRef': userRef,
      'amount': amount,
      'transactionType': transactionType,
      'source': source,
      'rewardRef': rewardRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class TransactionsRecordDocumentEquality
    implements Equality<TransactionsRecord> {
  const TransactionsRecordDocumentEquality();

  @override
  bool equals(TransactionsRecord? e1, TransactionsRecord? e2) {
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.userRef == e2?.userRef &&
        e1?.amount == e2?.amount &&
        e1?.transactionType == e2?.transactionType &&
        e1?.source == e2?.source &&
        e1?.rewardRef == e2?.rewardRef;
  }

  @override
  int hash(TransactionsRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.userRef,
        e?.amount,
        e?.transactionType,
        e?.source,
        e?.rewardRef
      ]);

  @override
  bool isValidKey(Object? o) => o is TransactionsRecord;
}
