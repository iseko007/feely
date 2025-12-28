// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class VoteResponseStruct extends FFFirebaseStruct {
  VoteResponseStruct({
    String? type,
    double? value,
    String? subtype,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _type = type,
        _value = value,
        _subtype = subtype,
        super(firestoreUtilData);

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "value" field.
  double? _value;
  double get value => _value ?? -1.0;
  set value(double? val) => _value = val;

  void incrementValue(double amount) => value = value + amount;

  bool hasValue() => _value != null;

  // "subtype" field.
  String? _subtype;
  String get subtype => _subtype ?? '';
  set subtype(String? val) => _subtype = val;

  bool hasSubtype() => _subtype != null;

  static VoteResponseStruct fromMap(Map<String, dynamic> data) =>
      VoteResponseStruct(
        type: data['type'] as String?,
        value: castToType<double>(data['value']),
        subtype: data['subtype'] as String?,
      );

  static VoteResponseStruct? maybeFromMap(dynamic data) => data is Map
      ? VoteResponseStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'type': _type,
        'value': _value,
        'subtype': _subtype,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'value': serializeParam(
          _value,
          ParamType.double,
        ),
        'subtype': serializeParam(
          _subtype,
          ParamType.String,
        ),
      }.withoutNulls;

  static VoteResponseStruct fromSerializableMap(Map<String, dynamic> data) =>
      VoteResponseStruct(
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        value: deserializeParam(
          data['value'],
          ParamType.double,
          false,
        ),
        subtype: deserializeParam(
          data['subtype'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'VoteResponseStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is VoteResponseStruct &&
        type == other.type &&
        value == other.value &&
        subtype == other.subtype;
  }

  @override
  int get hashCode => const ListEquality().hash([type, value, subtype]);
}

VoteResponseStruct createVoteResponseStruct({
  String? type,
  double? value,
  String? subtype,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    VoteResponseStruct(
      type: type,
      value: value,
      subtype: subtype,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

VoteResponseStruct? updateVoteResponseStruct(
  VoteResponseStruct? voteResponse, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    voteResponse
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addVoteResponseStructData(
  Map<String, dynamic> firestoreData,
  VoteResponseStruct? voteResponse,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (voteResponse == null) {
    return;
  }
  if (voteResponse.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && voteResponse.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final voteResponseData =
      getVoteResponseFirestoreData(voteResponse, forFieldValue);
  final nestedData =
      voteResponseData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = voteResponse.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getVoteResponseFirestoreData(
  VoteResponseStruct? voteResponse, [
  bool forFieldValue = false,
]) {
  if (voteResponse == null) {
    return {};
  }
  final firestoreData = mapToFirestore(voteResponse.toMap());

  // Add any Firestore field values
  voteResponse.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getVoteResponseListFirestoreData(
  List<VoteResponseStruct>? voteResponses,
) =>
    voteResponses?.map((e) => getVoteResponseFirestoreData(e, true)).toList() ??
    [];
