import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ClaimedBadgesRecord extends FirestoreRecord {
  ClaimedBadgesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "badgeRef" field.
  DocumentReference? _badgeRef;
  DocumentReference? get badgeRef => _badgeRef;
  bool hasBadgeRef() => _badgeRef != null;

  // "dateClaimed" field.
  DateTime? _dateClaimed;
  DateTime? get dateClaimed => _dateClaimed;
  bool hasDateClaimed() => _dateClaimed != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _badgeRef = snapshotData['badgeRef'] as DocumentReference?;
    _dateClaimed = snapshotData['dateClaimed'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('claimed_badges')
          : FirebaseFirestore.instance.collectionGroup('claimed_badges');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('claimed_badges').doc(id);

  static Stream<ClaimedBadgesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ClaimedBadgesRecord.fromSnapshot(s));

  static Future<ClaimedBadgesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ClaimedBadgesRecord.fromSnapshot(s));

  static ClaimedBadgesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ClaimedBadgesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ClaimedBadgesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ClaimedBadgesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ClaimedBadgesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ClaimedBadgesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createClaimedBadgesRecordData({
  DocumentReference? badgeRef,
  DateTime? dateClaimed,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'badgeRef': badgeRef,
      'dateClaimed': dateClaimed,
    }.withoutNulls,
  );

  return firestoreData;
}

class ClaimedBadgesRecordDocumentEquality
    implements Equality<ClaimedBadgesRecord> {
  const ClaimedBadgesRecordDocumentEquality();

  @override
  bool equals(ClaimedBadgesRecord? e1, ClaimedBadgesRecord? e2) {
    return e1?.badgeRef == e2?.badgeRef && e1?.dateClaimed == e2?.dateClaimed;
  }

  @override
  int hash(ClaimedBadgesRecord? e) =>
      const ListEquality().hash([e?.badgeRef, e?.dateClaimed]);

  @override
  bool isValidKey(Object? o) => o is ClaimedBadgesRecord;
}
