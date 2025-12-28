import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LoginCodesRecord extends FirestoreRecord {
  LoginCodesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  bool hasCode() => _code != null;

  // "childRef" field.
  DocumentReference? _childRef;
  DocumentReference? get childRef => _childRef;
  bool hasChildRef() => _childRef != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "used" field.
  bool? _used;
  bool get used => _used ?? false;
  bool hasUsed() => _used != null;

  // "parentRefs" field.
  List<DocumentReference>? _parentRefs;
  List<DocumentReference> get parentRefs => _parentRefs ?? const [];
  bool hasParentRefs() => _parentRefs != null;

  void _initializeFields() {
    _code = snapshotData['code'] as String?;
    _childRef = snapshotData['childRef'] as DocumentReference?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _used = snapshotData['used'] as bool?;
    _parentRefs = getDataList(snapshotData['parentRefs']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('loginCodes');

  static Stream<LoginCodesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LoginCodesRecord.fromSnapshot(s));

  static Future<LoginCodesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LoginCodesRecord.fromSnapshot(s));

  static LoginCodesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LoginCodesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LoginCodesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LoginCodesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LoginCodesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LoginCodesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLoginCodesRecordData({
  String? code,
  DocumentReference? childRef,
  DateTime? createdTime,
  bool? used,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'code': code,
      'childRef': childRef,
      'created_time': createdTime,
      'used': used,
    }.withoutNulls,
  );

  return firestoreData;
}

class LoginCodesRecordDocumentEquality implements Equality<LoginCodesRecord> {
  const LoginCodesRecordDocumentEquality();

  @override
  bool equals(LoginCodesRecord? e1, LoginCodesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.code == e2?.code &&
        e1?.childRef == e2?.childRef &&
        e1?.createdTime == e2?.createdTime &&
        e1?.used == e2?.used &&
        listEquality.equals(e1?.parentRefs, e2?.parentRefs);
  }

  @override
  int hash(LoginCodesRecord? e) => const ListEquality()
      .hash([e?.code, e?.childRef, e?.createdTime, e?.used, e?.parentRefs]);

  @override
  bool isValidKey(Object? o) => o is LoginCodesRecord;
}
