// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ChildStruct extends FFFirebaseStruct {
  ChildStruct({
    String? name,
    int? age,
    String? key,
    String? avatar,
    String? sex,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _age = age,
        _key = key,
        _avatar = avatar,
        _sex = sex,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  set age(int? val) => _age = val;

  void incrementAge(int amount) => age = age + amount;

  bool hasAge() => _age != null;

  // "key" field.
  String? _key;
  String get key => _key ?? '';
  set key(String? val) => _key = val;

  bool hasKey() => _key != null;

  // "avatar" field.
  String? _avatar;
  String get avatar => _avatar ?? '';
  set avatar(String? val) => _avatar = val;

  bool hasAvatar() => _avatar != null;

  // "sex" field.
  String? _sex;
  String get sex => _sex ?? '';
  set sex(String? val) => _sex = val;

  bool hasSex() => _sex != null;

  static ChildStruct fromMap(Map<String, dynamic> data) => ChildStruct(
        name: data['name'] as String?,
        age: castToType<int>(data['age']),
        key: data['key'] as String?,
        avatar: data['avatar'] as String?,
        sex: data['sex'] as String?,
      );

  static ChildStruct? maybeFromMap(dynamic data) =>
      data is Map ? ChildStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'age': _age,
        'key': _key,
        'avatar': _avatar,
        'sex': _sex,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'age': serializeParam(
          _age,
          ParamType.int,
        ),
        'key': serializeParam(
          _key,
          ParamType.String,
        ),
        'avatar': serializeParam(
          _avatar,
          ParamType.String,
        ),
        'sex': serializeParam(
          _sex,
          ParamType.String,
        ),
      }.withoutNulls;

  static ChildStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChildStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        age: deserializeParam(
          data['age'],
          ParamType.int,
          false,
        ),
        key: deserializeParam(
          data['key'],
          ParamType.String,
          false,
        ),
        avatar: deserializeParam(
          data['avatar'],
          ParamType.String,
          false,
        ),
        sex: deserializeParam(
          data['sex'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ChildStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ChildStruct &&
        name == other.name &&
        age == other.age &&
        key == other.key &&
        avatar == other.avatar &&
        sex == other.sex;
  }

  @override
  int get hashCode => const ListEquality().hash([name, age, key, avatar, sex]);
}

ChildStruct createChildStruct({
  String? name,
  int? age,
  String? key,
  String? avatar,
  String? sex,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ChildStruct(
      name: name,
      age: age,
      key: key,
      avatar: avatar,
      sex: sex,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ChildStruct? updateChildStruct(
  ChildStruct? child, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    child
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addChildStructData(
  Map<String, dynamic> firestoreData,
  ChildStruct? child,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (child == null) {
    return;
  }
  if (child.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && child.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final childData = getChildFirestoreData(child, forFieldValue);
  final nestedData = childData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = child.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getChildFirestoreData(
  ChildStruct? child, [
  bool forFieldValue = false,
]) {
  if (child == null) {
    return {};
  }
  final firestoreData = mapToFirestore(child.toMap());

  // Add any Firestore field values
  child.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getChildListFirestoreData(
  List<ChildStruct>? childs,
) =>
    childs?.map((e) => getChildFirestoreData(e, true)).toList() ?? [];
