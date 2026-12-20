import 'package:flutter/material.dart';

/// A crop can have been sown up to two years ago, never in the future.
Future<DateTime?> pickSowingDate(BuildContext context, DateTime current) {
  final today = DateUtils.dateOnly(DateTime.now());
  final earliest = DateTime(today.year - 2);
  return showDatePicker(
    context: context,
    initialDate: current.isBefore(earliest)
        ? earliest
        : current.isAfter(today)
        ? today
        : current,
    firstDate: earliest,
    lastDate: today,
  );
}
