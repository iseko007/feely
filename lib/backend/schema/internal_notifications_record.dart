import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InternalNotificationsRecord extends FirestoreRecord {
  InternalNotificationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "dateCreated" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "seen" field.
  bool? _seen;
  bool get seen => _seen ?? false;
  bool hasSeen() => _seen != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _description = snapshotData['description'] as String?;
    _user = snapshotData['user'] as DocumentReference?;
    _dateCreated = snapshotData['dateCreated'] as DateTime?;
    _seen = snapshotData['seen'] as bool?;
    _type = snapshotData['type'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('internalNotifications');

  static Stream<InternalNotificationsRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => InternalNotificationsRecord.fromSnapshot(s));

  static Future<InternalNotificationsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => InternalNotificationsRecord.fromSnapshot(s));

  static InternalNotificationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InternalNotificationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InternalNotificationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InternalNotificationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InternalNotificationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InternalNotificationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInternalNotificationsRecordData({
  String? title,
  String? description,
  DocumentReference? user,
  DateTime? dateCreated,
  bool? seen,
  String? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'description': description,
      'user': user,
      'dateCreated': dateCreated,
      'seen': seen,
      'type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class InternalNotificationsRecordDocumentEquality
    implements Equality<InternalNotificationsRecord> {
  const InternalNotificationsRecordDocumentEquality();

  @override
  bool equals(
      InternalNotificationsRecord? e1, InternalNotificationsRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.user == e2?.user &&
        e1?.dateCreated == e2?.dateCreated &&
        e1?.seen == e2?.seen &&
        e1?.type == e2?.type;
  }

  @override
  int hash(InternalNotificationsRecord? e) => const ListEquality().hash(
      [e?.title, e?.description, e?.user, e?.dateCreated, e?.seen, e?.type]);

  @override
  bool isValidKey(Object? o) => o is InternalNotificationsRecord;
}
