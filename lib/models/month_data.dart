class MonthData {
  final int year;
  final int month;
  late List<String?> studyTimes;
  late List<String?> exerciseTimes;
  late List<String?> memos;

  MonthData({required this.year, required this.month}) {
    final days = DateTime(year, month + 1, 0).day;
    studyTimes = List<String?>.filled(days, null, growable: false);
    exerciseTimes = List<String?>.filled(days, null, growable: false);
    memos = List<String?>.filled(days, null, growable: false);
  }

  bool get hasData =>
      studyTimes.any((t) => t != null) ||
      exerciseTimes.any((t) => t != null) ||
      memos.any((t) => t != null);

  int get studyDays => studyTimes.where((t) => t != null).length;
  int get exerciseDays => exerciseTimes.where((t) => t != null).length;

  int get totalStudySeconds =>
      studyTimes.whereType<String>().fold(0, (sum, t) => sum + parseSeconds(t));

  int get totalExerciseSeconds => exerciseTimes
      .whereType<String>()
      .fold(0, (sum, t) => sum + parseSeconds(t));

  static int parseSeconds(String time) {
    int total = 0;
    final h = RegExp(r'(\d+)시간').firstMatch(time);
    final m = RegExp(r'(\d+)분').firstMatch(time);
    final s = RegExp(r'(\d+)초').firstMatch(time);
    if (h != null) total += int.parse(h.group(1)!) * 3600;
    if (m != null) total += int.parse(m.group(1)!) * 60;
    if (s != null) total += int.parse(s.group(1)!);
    return total;
  }

  // 셀/통계 표시용: 1시간 미만 → 분초, 1시간 이상 → 초 반올림 후 시분만
  static String formatForDisplay(int seconds) {
    if (seconds == 0) return '0초';
    if (seconds < 3600) {
      final m = seconds ~/ 60;
      final s = seconds % 60;
      if (m > 0 && s > 0) return '$m분 $s초';
      if (m > 0) return '$m분';
      return '$s초';
    } else {
      final h = seconds ~/ 3600;
      int m = (seconds % 3600) ~/ 60;
      final s = seconds % 60;
      if (s >= 30) m++;
      final totalH = h + m ~/ 60;
      final remainM = m % 60;
      if (remainM > 0) return '$totalH시간 $remainM분';
      return '$totalH시간';
    }
  }

  static String formatSeconds(int seconds) => formatForDisplay(seconds);
}
