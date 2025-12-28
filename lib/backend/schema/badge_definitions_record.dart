import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BadgeDefinitionsRecord extends FirestoreRecord {
  BadgeDefinitionsRecord._(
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

  // "imageUrl" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "subtype" field.
  String? _subtype;
  String get subtype => _subtype ?? '';
  bool hasSubtype() => _subtype != null;

  // "threshold" field.
  int? _threshold;
  int get threshold => _threshold ?? 0;
  bool hasThreshold() => _threshold != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _description = snapshotData['description'] as String?;
    _imageUrl = snapshotData['imageUrl'] as String?;
    _category = snapshotData['category'] as String?;
    _subtype = snapshotData['subtype'] as String?;
    _threshold = castToType<int>(snapshotData['threshold']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('badgeDefinitions');

  static Stream<BadgeDefinitionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BadgeDefinitionsRecord.fromSnapshot(s));

  static Future<BadgeDefinitionsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => BadgeDefinitionsRecord.fromSnapshot(s));

  static BadgeDefinitionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BadgeDefinitionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BadgeDefinitionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BadgeDefinitionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BadgeDefinitionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BadgeDefinitionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBadgeDefinitionsRecordData({
  String? title,
  String? description,
  String? imageUrl,
  String? category,
  String? subtype,
  int? threshold,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'category': category,
      'subtype': subtype,
      'threshold': threshold,
    }.withoutNulls,
  );

  return firestoreData;
}

class BadgeDefinitionsRecordDocumentEquality
    implements Equality<BadgeDefinitionsRecord> {
  const BadgeDefinitionsRecordDocumentEquality();

  @override
  bool equals(BadgeDefinitionsRecord? e1, BadgeDefinitionsRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.imageUrl == e2?.imageUrl &&
        e1?.category == e2?.category &&
        e1?.subtype == e2?.subtype &&
        e1?.threshold == e2?.threshold;
  }

  @override
  int hash(BadgeDefinitionsRecord? e) => const ListEquality().hash([
        e?.title,
        e?.description,
        e?.imageUrl,
        e?.category,
        e?.subtype,
        e?.threshold
      ]);

  @override
  bool isValidKey(Object? o) => o is BadgeDefinitionsRecord;
}
