import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

List<String>? reminderCheckinTimes() {
  List<String> times = ['Изкл.'];

  for (int hour = 6; hour <= 22; hour++) {
    for (int minute = 0; minute < 60; minute += 30) {
      // Stop adding minutes after 22:00 (no 22:30)
      if (hour == 22 && minute > 0) break;

      String h = hour.toString().padLeft(2, '0');
      String m = minute.toString().padLeft(2, '0');
      times.add('$h:$m');
    }
  }

  return times;
}

List<String>? pastWeekInitials() {
  final now = DateTime.now();
  final days = <String>[];
  final weekdayInitials = ['M', 'T', 'W', 'T', 'F', 'S', 'S']; // Monday = 1

  for (int i = 6; i >= 0; i--) {
    final pastDay = now.subtract(Duration(days: i));
    final index = pastDay.weekday - 1; // DateTime.weekday: Monday=1..Sunday=7
    days.add(weekdayInitials[index]);
  }

  return days;
}

List<DateTime>? pastWeekDates() {
  final now = DateTime.now();
  final dates = <DateTime>[];

  for (int i = 6; i >= 0; i--) {
    dates.add(
        DateTime(now.year, now.month, now.day).subtract(Duration(days: i)));
  }

  return dates;
}

double calculateMoodScore(List<int>? scores) {
  if (scores == null || scores.isEmpty) return 0.0;
  final total = scores.reduce((a, b) => a + b);
  return total / scores.length;
}

double calculateMoodScoreProgress(
  List<int>? scores,
  int count,
) {
  if (scores == null || scores.isEmpty) return 0.0;
  return scores.length / count;
}

DateTime startOfNextDay(DateTime date) {
  final todayMidnight = DateTime(date.year, date.month, date.day);
  return todayMidnight.add(Duration(days: 1));
}

DateTime startOfDay(DateTime date) {
  return DateTime(date.year, date.month, date.day);
}

int dayOfYearAsNum(DateTime today) {
  final startOfYear = DateTime(today.year, 1, 1);

  // Calculate the difference in days
  final difference = today.difference(startOfYear).inDays;

  // Add 1 because Jan 1st is day 1
  return difference + 1;
}

double calculateNewAverageFromOld(
  double oldAverage,
  int oldCount,
  int newScore,
) {
  int newCount = oldCount + 1;
  double newAverage = (oldAverage * oldCount + newScore) / newCount;
  return newAverage;
}

List<DateTime> getWeekRange(DateTime today) {
  // Normalize today to midnight
  DateTime normalizedToday = DateTime(today.year, today.month, today.day);

  // Monday (start of week)
  int daysFromMonday = normalizedToday.weekday - DateTime.monday;
  DateTime startOfWeek =
      normalizedToday.subtract(Duration(days: daysFromMonday));

  // Sunday (end of week, set to end of day)
  DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));
  endOfWeek =
      DateTime(endOfWeek.year, endOfWeek.month, endOfWeek.day, 23, 59, 59, 999);

  return [startOfWeek, endOfWeek];
}

List<DateTime> getLast4WeeksRange(DateTime today) {
  // 1) normalize today to midnight
  final localToday = today.toLocal();
  final normalized =
      DateTime(localToday.year, localToday.month, localToday.day);

  // 2) find Monday of current week at 00:00
  final daysFromMon = normalized.weekday - DateTime.monday;
  final startOfCurrentWeek = normalized.subtract(Duration(days: daysFromMon));

  // 3) end of current week at 23:59:59.999
  final endOfCurrentWeek = DateTime(
    startOfCurrentWeek.year,
    startOfCurrentWeek.month,
    startOfCurrentWeek.day + 6,
    23,
    59,
    59,
    999,
  );

  // 4) Monday 3 weeks ago (start of week 1)
  final startOfFirstWeek =
      startOfCurrentWeek.subtract(const Duration(days: 7 * 3));

  return [startOfFirstWeek, endOfCurrentWeek];
}

List<DateTime> getYearRange(DateTime today) {
  // First day of the year at midnight
  DateTime startOfYear = DateTime(today.year, 1, 1);

  // Last day of the year at end of day
  DateTime endOfYear = DateTime(today.year, 12, 31, 23, 59, 59, 999);

  return [startOfYear, endOfYear];
}

List<DataPointsStruct> setDailyMoods(
  List<DailySummaryRecord> docs,
  DateTime today,
) {
  final normalizedToday = DateTime(today.year, today.month, today.day);
  final daysFromMon = normalizedToday.weekday - DateTime.monday;
  final startOfWeek = normalizedToday.subtract(Duration(days: daysFromMon));

  final weekDates = List.generate(7, (i) {
    return DateTime(
      startOfWeek.year,
      startOfWeek.month,
      startOfWeek.day + i,
    );
  });

  // Bulgarian weekday labels exactly as requested
  const weekDayLabels = {
    1: 'Пон',
    2: 'Вт',
    3: 'Ср',
    4: 'Чет',
    5: 'Пет',
    6: 'Съб',
    7: 'Нед',
  };

  return weekDates.map((date) {
    double value = 0;
    for (final doc in docs) {
      final d = doc.date;
      if (d != null &&
          d.year == date.year &&
          d.month == date.month &&
          d.day == date.day) {
        value = doc.average ?? 0;
        break;
      }
    }

    return DataPointsStruct(
      date: date,
      value: value,
      label: weekDayLabels[date.weekday] ?? '',
    );
  }).toList();
}

List<DataPointsStruct> setDailyDayNCircle(
  List<ChildReportsRecord> docs,
  DateTime today,
) {
  // Normalize “today” to midnight
  final normalizedToday = DateTime(today.year, today.month, today.day);
  // Find Monday of this week
  final daysFromMon = normalizedToday.weekday - DateTime.monday;
  final startOfWeek = normalizedToday.subtract(Duration(days: daysFromMon));

  // Build the seven dates (Mon → Sun)
  final weekDates = List.generate(7, (i) {
    return DateTime(
      startOfWeek.year,
      startOfWeek.month,
      startOfWeek.day + i,
    );
  });

  // Bulgarian labels
  const weekDayLabels = {
    1: 'Пон',
    2: 'Вт',
    3: 'Ср',
    4: 'Чет',
    5: 'Пет',
    6: 'Съб',
    7: 'Нед',
  };

  return weekDates.map((date) {
    // Gather all scores for this exact date
    final scores = docs
        .where((doc) {
          final d = doc.dateCreated;
          return d != null &&
              d.year == date.year &&
              d.month == date.month &&
              d.day == date.day;
        })
        .map((doc) => doc.moodScore ?? 0)
        .toList();

    // Compute average (0.0 if no entries)
    final value = scores.isEmpty
        ? 0.0
        : scores.fold<int>(0, (a, b) => a + b) / scores.length;

    return DataPointsStruct(
      date: date,
      value: double.parse(value.toStringAsFixed(1)),
      label: weekDayLabels[date.weekday] ?? '',
    );
  }).toList();
}

List<DataPointsStruct> setMonthlyMoods(
  List<MonthlySummaryRecord> docs,
  DateTime today,
) {
  // 1) Extract year and current month
  final year = today.year;
  final currentMonth = today.month;

  // 2) Generate a DateTime for each month from January to the current month
  final monthStarts = List<DateTime>.generate(
    currentMonth,
    (i) => DateTime(year, i + 1, 1),
  );

  // 3) Bulgarian short‐month labels
  const monthLabelsBg = [
    'Ян',
    'Фе',
    'Ма',
    'Ап',
    'Ма',
    'Юн',
    'Юл',
    'Ав',
    'Се',
    'Ок',
    'Но',
    'Де',
  ];

  // 4) Map each month to a DataPointsStruct
  return monthStarts.map((monthStart) {
    // Find matching doc by monthStart
    double rawValue = 0.0;
    for (final doc in docs) {
      final ms = doc.monthStart;
      if (ms != null &&
          ms.year == monthStart.year &&
          ms.month == monthStart.month) {
        rawValue = doc.average ?? 0.0;
        break;
      }
    }

    // Round to one decimal place
    final value = (rawValue * 10).round() / 10;

    return DataPointsStruct(
      date: monthStart,
      value: value,
      label: monthLabelsBg[monthStart.month - 1],
    );
  }).toList();
}

List<DataPointsStruct> setWeeklyMoods(
  List<WeeklySummaryRecord> docs,
  List<DateTime> last4WeekBounds,
) {
  final startOfFirstWeek = last4WeekBounds[0];
  final localFirstWeek = startOfFirstWeek.toLocal();
  final firstWeekStart = DateTime(
    localFirstWeek.year,
    localFirstWeek.month,
    localFirstWeek.day,
  );

  final List<WeeklySummaryRecord?> slots = List.filled(4, null);
  for (final doc in docs) {
    final sd = doc.startDate;
    if (sd == null) continue;

    final localStartDate = sd.toLocal();
    final normalizedStartDate =
        DateTime(localStartDate.year, localStartDate.month, localStartDate.day);

    final diffDays = normalizedStartDate.difference(firstWeekStart).inDays;
    final idx = diffDays ~/ 7;
    if (idx >= 0 && idx < 4) slots[idx] = doc;
  }

  final dateFormat = DateFormat('d.MM');

  return List.generate(4, (i) {
    // Use date arithmetic by reconstructing the date
    final weekStart = DateTime(
      firstWeekStart.year,
      firstWeekStart.month,
      firstWeekStart.day + (7 * i),
    );
    final weekEnd = DateTime(
      firstWeekStart.year,
      firstWeekStart.month,
      firstWeekStart.day + (7 * i) + 6,
    );

    final record = slots[i];
    final rawValue = record?.average ?? 0.0;
    final value = (rawValue * 10).round() / 10;

    final label =
        '${dateFormat.format(weekStart)} - ${dateFormat.format(weekEnd)}';

    return DataPointsStruct(
      date: weekStart,
      value: value,
      label: label,
    );
  });
}

DateTime getStartOfMonth(DateTime today) {
  return DateTime(today.year, today.month, 1);
}

DateTime getStartOfYear(DateTime today) {
  return DateTime(today.year, 1, 1);
}

int moodBadgesSort(String title) {
  const categoryOrder = <String>[
    'Първа крачка', // 0
    'Първи ден', // 1
    'Тридневна серия', // 2
    'Седмичен ритъм', // 3
    '14 дни без почивка', // 4
    'Месечен герой', // 5
    'Неуморим', // 6
  ];

  final idx = categoryOrder.indexOf(title);
  // If title isn’t in the list, put it after these 7
  return idx >= 0 ? idx : categoryOrder.length;
}

int circleBadgesSort(String title) {
  const categoryOrder = <String>[
    'Започна "Моят кръг"', // 0
    'Кръг на доверието', // 1
    'Радар за чувства', // 2
  ];

  final idx = categoryOrder.indexOf(title);
  // If title isn’t in the list, put it after these 3
  return idx >= 0 ? idx : categoryOrder.length;
}

int circleBadgesSort2(String title) {
  const categoryOrder = <String>[
    'Честен приятел', // 0
    'Семейно огледало', // 1
    'Ученик с мнение', // 2
    'Училищен компас', // 3
  ];

  final idx = categoryOrder.indexOf(title);
  // If title isn’t in the list, put it after these 4
  return idx >= 0 ? idx : categoryOrder.length;
}

int dayBadgesSort(String title) {
  const categoryOrder = <String>[
    'Започна "Моят ден"', // 0
    'Седмица на самоопознаване', // 1
    'Изследовател на деня', // 2
    'Енергичен изследовател', // 3
    'Упорит ученик', // 4
    'Смело сърце', // 5
    'Спящ герой', // 6
    'Топло сърце', // 7
    'Ловец на радости', // 8
  ];

  final idx = categoryOrder.indexOf(title);
  // If title isn’t in the list, put it after these 9
  return idx >= 0 ? idx : categoryOrder.length;
}

DateTime getYesterdayDate(DateTime today) {
  final normalizedToday = DateTime(today.year, today.month, today.day);

  // Subtract one day to get yesterday
  return normalizedToday.subtract(Duration(days: 1));
}

double averageMoodScore(List<int> scores) {
  if (scores.isEmpty) return 0.0;
  final sum = scores.fold<int>(0, (total, s) => total + s);
  final avg = sum / scores.length;
  // Round & format to 1 decimal place, then parse back to double
  return double.parse(avg.toStringAsFixed(1));
}

List<String> getParams(String url) {
  Uri uri = Uri.parse(url);
  String? param1 = uri.queryParameters['ref'];
  String? param2 = uri.queryParameters['code'];
  return [param1 ?? '', param2 ?? ''];
}

List<String> appendListStrings(
  List<String> list1,
  List<String> list2,
) {
  return [...list1, ...list2];
}

String? getBulgarianSubtypeLabel(String type) {
  const typeToBulgarian = {
    'family': 'Семейство',
    'friends': 'Приятели',
    'teachers': 'Учители',
    'classmates': 'Съученици',
    'energy': 'Енергичност',
    'tasks': 'Училищни задачи',
    'confidence': 'Самоувереност',
    'sleep': 'Сън',
    'love': 'Обич',
    'fun': 'Забавление',
  };

  return typeToBulgarian[type];
}

int? dateDiff(
  DateTime? start,
  DateTime? end,
) {
  final startWithoutTime = DateTime(start!.year, start.month, start.day);
  final endWithoutTime = DateTime(end!.year, end.month, end.day);
  final difference = endWithoutTime.difference(startWithoutTime);
  return difference.inDays;
}

String replaceCountPlaceholderBadges(
  int count,
  String text,
) {
  // If text is null or empty, return it
  if (text == null || text.isEmpty) return text;

  const placeholder = '{{count}}';

  // If placeholder doesn't exist in the string, return original
  if (!text.contains(placeholder)) return text;

  // Replace placeholder with count
  return text.replaceAll(placeholder, count.toString());
}
