import 'package:cloud_firestore/cloud_firestore.dart';

/// Reads a Firestore timestamp (or a DateTime / millis) as a DateTime.
DateTime? readDate(Object? value) => switch (value) {
  Timestamp t => t.toDate(),
  DateTime d => d,
  int ms => DateTime.fromMillisecondsSinceEpoch(ms),
  _ => null,
};

/// Writes a DateTime as a Firestore timestamp (null stays null).
Timestamp? writeDate(DateTime? value) =>
    value == null ? null : Timestamp.fromDate(value);

int? readInt(Object? value) => switch (value) {
  int i => i,
  num n => n.round(),
  String s => int.tryParse(s),
  _ => null,
};

double? readDouble(Object? value) => switch (value) {
  num n => n.toDouble(),
  String s => double.tryParse(s),
  _ => null,
};

List<String> readStringList(Object? value) => value is List
    ? value.whereType<String>().where((s) => s.trim().isNotEmpty).toList()
    : const [];

/// Looks up an enum by its `name`, with a fallback for unknown values.
T readEnum<T extends Enum>(List<T> values, Object? name, T fallback) =>
    values.where((v) => v.name == name).firstOrNull ?? fallback;
