import 'package:collection/collection.dart';

enum DayTypes {
  energy,
  tasks,
  confidence,
  sleep,
  love,
  fun,
}

enum CircleTypes {
  family,
  friends,
  teachers,
  classmates,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (DayTypes):
      return DayTypes.values.deserialize(value) as T?;
    case (CircleTypes):
      return CircleTypes.values.deserialize(value) as T?;
    default:
      return null;
  }
}
