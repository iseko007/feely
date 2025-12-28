// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class DataPointsStruct extends FFFirebaseStruct {
  DataPointsStruct({
    DateTime? date,
    double? value,
    String? label,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _date = date,
        _value = value,
        _label = label,
        super(firestoreUtilData);

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "value" field.
  double? _value;
  double get value => _value ?? 0.0;
  set value(double? val) => _value = val;

  void incrementValue(double amount) => value = value + amount;

  bool hasValue() => _value != null;

  // "label" field.
  String? _label;
  String get label => _label ?? '';
  set label(String? val) => _label = val;

  bool hasLabel() => _label != null;

  static DataPointsStruct fromMap(Map<String, dynamic> data) =>
      DataPointsStruct(
        date: data['date'] as DateTime?,
        value: castToType<double>(data['value']),
        label: data['label'] as String?,
      );

  static DataPointsStruct? maybeFromMap(dynamic data) => data is Map
      ? DataPointsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'date': _date,
        'value': _value,
        'label': _label,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'value': serializeParam(
          _value,
          ParamType.double,
        ),
        'label': serializeParam(
          _label,
          ParamType.String,
        ),
      }.withoutNulls;

  static DataPointsStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataPointsStruct(
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        value: deserializeParam(
          data['value'],
          ParamType.double,
          false,
        ),
        label: deserializeParam(
          data['label'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DataPointsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataPointsStruct &&
        date == other.date &&
        value == other.value &&
        label == other.label;
  }

  @override
  int get hashCode => const ListEquality().hash([date, value, label]);
}

DataPointsStruct createDataPointsStruct({
  DateTime? date,
  double? value,
  String? label,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataPointsStruct(
      date: date,
      value: value,
      label: label,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataPointsStruct? updateDataPointsStruct(
  DataPointsStruct? dataPoints, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataPoints
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataPointsStructData(
  Map<String, dynamic> firestoreData,
  DataPointsStruct? dataPoints,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataPoints == null) {
    return;
  }
  if (dataPoints.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataPoints.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataPointsData = getDataPointsFirestoreData(dataPoints, forFieldValue);
  final nestedData = dataPointsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataPoints.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataPointsFirestoreData(
  DataPointsStruct? dataPoints, [
  bool forFieldValue = false,
]) {
  if (dataPoints == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataPoints.toMap());

  // Add any Firestore field values
  dataPoints.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataPointsListFirestoreData(
  List<DataPointsStruct>? dataPointss,
) =>
    dataPointss?.map((e) => getDataPointsFirestoreData(e, true)).toList() ?? [];
