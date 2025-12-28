import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ArticlesRecord extends FirestoreRecord {
  ArticlesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "categories" field.
  List<String>? _categories;
  List<String> get categories => _categories ?? const [];
  bool hasCategories() => _categories != null;

  // "timeToRead" field.
  int? _timeToRead;
  int get timeToRead => _timeToRead ?? 0;
  bool hasTimeToRead() => _timeToRead != null;

  // "author" field.
  String? _author;
  String get author => _author ?? '';
  bool hasAuthor() => _author != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "paragraphs" field.
  List<ArticleParagraphsStruct>? _paragraphs;
  List<ArticleParagraphsStruct> get paragraphs => _paragraphs ?? const [];
  bool hasParagraphs() => _paragraphs != null;

  // "readerType" field.
  String? _readerType;
  String get readerType => _readerType ?? '';
  bool hasReaderType() => _readerType != null;

  void _initializeFields() {
    _image = snapshotData['image'] as String?;
    _categories = getDataList(snapshotData['categories']);
    _timeToRead = castToType<int>(snapshotData['timeToRead']);
    _author = snapshotData['author'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _title = snapshotData['title'] as String?;
    _paragraphs = getStructList(
      snapshotData['paragraphs'],
      ArticleParagraphsStruct.fromMap,
    );
    _readerType = snapshotData['readerType'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('articles');

  static Stream<ArticlesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ArticlesRecord.fromSnapshot(s));

  static Future<ArticlesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ArticlesRecord.fromSnapshot(s));

  static ArticlesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ArticlesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ArticlesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ArticlesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ArticlesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ArticlesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createArticlesRecordData({
  String? image,
  int? timeToRead,
  String? author,
  DateTime? date,
  String? title,
  String? readerType,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'image': image,
      'timeToRead': timeToRead,
      'author': author,
      'date': date,
      'title': title,
      'readerType': readerType,
    }.withoutNulls,
  );

  return firestoreData;
}

class ArticlesRecordDocumentEquality implements Equality<ArticlesRecord> {
  const ArticlesRecordDocumentEquality();

  @override
  bool equals(ArticlesRecord? e1, ArticlesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.image == e2?.image &&
        listEquality.equals(e1?.categories, e2?.categories) &&
        e1?.timeToRead == e2?.timeToRead &&
        e1?.author == e2?.author &&
        e1?.date == e2?.date &&
        e1?.title == e2?.title &&
        listEquality.equals(e1?.paragraphs, e2?.paragraphs) &&
        e1?.readerType == e2?.readerType;
  }

  @override
  int hash(ArticlesRecord? e) => const ListEquality().hash([
        e?.image,
        e?.categories,
        e?.timeToRead,
        e?.author,
        e?.date,
        e?.title,
        e?.paragraphs,
        e?.readerType
      ]);

  @override
  bool isValidKey(Object? o) => o is ArticlesRecord;
}
