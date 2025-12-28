// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ArticleParagraphsStruct extends FFFirebaseStruct {
  ArticleParagraphsStruct({
    String? title,
    String? body,
    String? key,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _title = title,
        _body = body,
        _key = key,
        super(firestoreUtilData);

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "body" field.
  String? _body;
  String get body => _body ?? '';
  set body(String? val) => _body = val;

  bool hasBody() => _body != null;

  // "key" field.
  String? _key;
  String get key => _key ?? '';
  set key(String? val) => _key = val;

  bool hasKey() => _key != null;

  static ArticleParagraphsStruct fromMap(Map<String, dynamic> data) =>
      ArticleParagraphsStruct(
        title: data['title'] as String?,
        body: data['body'] as String?,
        key: data['key'] as String?,
      );

  static ArticleParagraphsStruct? maybeFromMap(dynamic data) => data is Map
      ? ArticleParagraphsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'title': _title,
        'body': _body,
        'key': _key,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'body': serializeParam(
          _body,
          ParamType.String,
        ),
        'key': serializeParam(
          _key,
          ParamType.String,
        ),
      }.withoutNulls;

  static ArticleParagraphsStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ArticleParagraphsStruct(
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        body: deserializeParam(
          data['body'],
          ParamType.String,
          false,
        ),
        key: deserializeParam(
          data['key'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ArticleParagraphsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ArticleParagraphsStruct &&
        title == other.title &&
        body == other.body &&
        key == other.key;
  }

  @override
  int get hashCode => const ListEquality().hash([title, body, key]);
}

ArticleParagraphsStruct createArticleParagraphsStruct({
  String? title,
  String? body,
  String? key,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ArticleParagraphsStruct(
      title: title,
      body: body,
      key: key,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ArticleParagraphsStruct? updateArticleParagraphsStruct(
  ArticleParagraphsStruct? articleParagraphs, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    articleParagraphs
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addArticleParagraphsStructData(
  Map<String, dynamic> firestoreData,
  ArticleParagraphsStruct? articleParagraphs,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (articleParagraphs == null) {
    return;
  }
  if (articleParagraphs.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && articleParagraphs.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final articleParagraphsData =
      getArticleParagraphsFirestoreData(articleParagraphs, forFieldValue);
  final nestedData =
      articleParagraphsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = articleParagraphs.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getArticleParagraphsFirestoreData(
  ArticleParagraphsStruct? articleParagraphs, [
  bool forFieldValue = false,
]) {
  if (articleParagraphs == null) {
    return {};
  }
  final firestoreData = mapToFirestore(articleParagraphs.toMap());

  // Add any Firestore field values
  articleParagraphs.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getArticleParagraphsListFirestoreData(
  List<ArticleParagraphsStruct>? articleParagraphss,
) =>
    articleParagraphss
        ?.map((e) => getArticleParagraphsFirestoreData(e, true))
        .toList() ??
    [];
