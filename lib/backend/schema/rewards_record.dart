import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RewardsRecord extends FirestoreRecord {
  RewardsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "parentRef" field.
  DocumentReference? _parentRef;
  DocumentReference? get parentRef => _parentRef;
  bool hasParentRef() => _parentRef != null;

  // "childRef" field.
  DocumentReference? _childRef;
  DocumentReference? get childRef => _childRef;
  bool hasChildRef() => _childRef != null;

  // "rewardName" field.
  String? _rewardName;
  String get rewardName => _rewardName ?? '';
  bool hasRewardName() => _rewardName != null;

  // "rewardDescription" field.
  String? _rewardDescription;
  String get rewardDescription => _rewardDescription ?? '';
  bool hasRewardDescription() => _rewardDescription != null;

  // "rewardCost" field.
  int? _rewardCost;
  int get rewardCost => _rewardCost ?? 0;
  bool hasRewardCost() => _rewardCost != null;

  // "rewardIcon" field.
  String? _rewardIcon;
  String get rewardIcon => _rewardIcon ?? '';
  bool hasRewardIcon() => _rewardIcon != null;

  // "rewardClaimed" field.
  bool? _rewardClaimed;
  bool get rewardClaimed => _rewardClaimed ?? false;
  bool hasRewardClaimed() => _rewardClaimed != null;

  // "dateClaimed" field.
  DateTime? _dateClaimed;
  DateTime? get dateClaimed => _dateClaimed;
  bool hasDateClaimed() => _dateClaimed != null;

  void _initializeFields() {
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _parentRef = snapshotData['parentRef'] as DocumentReference?;
    _childRef = snapshotData['childRef'] as DocumentReference?;
    _rewardName = snapshotData['rewardName'] as String?;
    _rewardDescription = snapshotData['rewardDescription'] as String?;
    _rewardCost = castToType<int>(snapshotData['rewardCost']);
    _rewardIcon = snapshotData['rewardIcon'] as String?;
    _rewardClaimed = snapshotData['rewardClaimed'] as bool?;
    _dateClaimed = snapshotData['dateClaimed'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('rewards');

  static Stream<RewardsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RewardsRecord.fromSnapshot(s));

  static Future<RewardsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RewardsRecord.fromSnapshot(s));

  static RewardsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RewardsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RewardsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RewardsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RewardsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RewardsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRewardsRecordData({
  DateTime? dateCreated,
  DocumentReference? parentRef,
  DocumentReference? childRef,
  String? rewardName,
  String? rewardDescription,
  int? rewardCost,
  String? rewardIcon,
  bool? rewardClaimed,
  DateTime? dateClaimed,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateCreated': dateCreated,
      'parentRef': parentRef,
      'childRef': childRef,
      'rewardName': rewardName,
      'rewardDescription': rewardDescription,
      'rewardCost': rewardCost,
      'rewardIcon': rewardIcon,
      'rewardClaimed': rewardClaimed,
      'dateClaimed': dateClaimed,
    }.withoutNulls,
  );

  return firestoreData;
}

class RewardsRecordDocumentEquality implements Equality<RewardsRecord> {
  const RewardsRecordDocumentEquality();

  @override
  bool equals(RewardsRecord? e1, RewardsRecord? e2) {
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.parentRef == e2?.parentRef &&
        e1?.childRef == e2?.childRef &&
        e1?.rewardName == e2?.rewardName &&
        e1?.rewardDescription == e2?.rewardDescription &&
        e1?.rewardCost == e2?.rewardCost &&
        e1?.rewardIcon == e2?.rewardIcon &&
        e1?.rewardClaimed == e2?.rewardClaimed &&
        e1?.dateClaimed == e2?.dateClaimed;
  }

  @override
  int hash(RewardsRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.parentRef,
        e?.childRef,
        e?.rewardName,
        e?.rewardDescription,
        e?.rewardCost,
        e?.rewardIcon,
        e?.rewardClaimed,
        e?.dateClaimed
      ]);

  @override
  bool isValidKey(Object? o) => o is RewardsRecord;
}
