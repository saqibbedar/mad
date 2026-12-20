import 'package:flutter/material.dart';

/// One year back: the longest crop, sugarcane, is harvested after 365 days.
/// Last year stays open because wheat sown in November still grows in spring.
DateTime earliestSowingDate(DateTime today) =>
    DateTime(today.year - 1, today.month, today.day);

/// Offers the past year up to today, never the future.
Future<DateTime?> pickSowingDate(BuildContext context, DateTime current) {
  final today = DateUtils.dateOnly(DateTime.now());
  final earliest = earliestSowingDate(today);
  return showDatePicker(
    context: context,
    // A crop kept for longer than a year has a date outside the range.
    initialDate: current.isBefore(earliest)
        ? earliest
        : current.isAfter(today)
        ? today
        : current,
    firstDate: earliest,
    lastDate: today,
  );
}
