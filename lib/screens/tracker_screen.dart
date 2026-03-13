import 'package:flutter/material.dart';
import 'timer_screen.dart';
import 'manual_input_screen.dart';
import 'stats_screen.dart';
import '../widgets/stroked_text.dart';
import '../models/month_data.dart';

const Color kBackground = Color(0xFFD0F3ED);
const Color kBorder = Color(0xFF12AFCB);
const Color kHighlight = Color(0xFF9EE6D9);

const List<String> _monthNames = [
  '',
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

const List<String> _dayNames = ['일', '월', '화', '수', '목', '금', '토'];

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  // ⚠️ 테스트용 더미 데이터 — 확인 후 아래 _allData 초기화 블록 삭제
  final Map<String, MonthData> _allData = () {
    final now = DateTime.now();
    final prevYear = now.month == 1 ? now.year - 1 : now.year;
    final prevMonth = now.month == 1 ? 12 : now.month - 1;
    final data = <String, MonthData>{};
    final prev = MonthData(year: prevYear, month: prevMonth);
    prev.studyTimes[0]  = '1시간 30분 12초';
    prev.studyTimes[2]  = '2시간 15분 0초';
    prev.studyTimes[4]  = '45분 20초';
    prev.studyTimes[7]  = '1시간 0분 0초';
    prev.studyTimes[10] = '3시간 10분 5초';
    prev.exerciseTimes[1]  = '30분 0초';
    prev.exerciseTimes[3]  = '1시간 5분 30초';
    prev.exerciseTimes[6]  = '50분 0초';
    prev.exerciseTimes[9]  = '40분 15초';
    data['$prevYear-$prevMonth'] = prev;
    return data;
  }();
  // ⚠️ 테스트용 더미 데이터 끝
  int _year = DateTime.now().year;
  int _month = DateTime.now().month;

  String get _key => '$_year-$_month';

  MonthData get _currentData {
    _allData.putIfAbsent(_key, () => MonthData(year: _year, month: _month));
    return _allData[_key]!;
  }

  List<String> _generateDates(int year, int month) {
    final days = DateTime(year, month + 1, 0).day;
    return List.generate(days, (i) {
      final dow = DateTime(year, month, i + 1).weekday % 7;
      return '${i + 1}일 (${_dayNames[dow]})';
    });
  }

  // 가장 이른 기록이 있는 달 (없으면 null)
  ({int year, int month})? get _earliestDataMonth {
    int? minVal;
    int? minYear, minMonth;
    for (final entry in _allData.entries) {
      if (entry.value.hasData) {
        final parts = entry.key.split('-');
        final y = int.parse(parts[0]);
        final m = int.parse(parts[1]);
        final val = y * 12 + m;
        if (minVal == null || val < minVal) {
          minVal = val;
          minYear = y;
          minMonth = m;
        }
      }
    }
    if (minYear == null) return null;
    return (year: minYear, month: minMonth!);
  }

  bool get _canGoPrev {
    final earliest = _earliestDataMonth;
    if (earliest == null) return false; // 기록 없으면 과거 이동 불가
    return _year * 12 + _month > earliest.year * 12 + earliest.month;
  }

  bool get _isCurrentMonth {
    final now = DateTime.now();
    return _year == now.year && _month == now.month;
  }

  void _prevMonth() {
    if (!_canGoPrev) return;
    setState(() {
      if (_month == 1) {
        _year--;
        _month = 12;
      } else {
        _month--;
      }
    });
  }

  void _nextMonth() {
    if (_isCurrentMonth) return;
    setState(() {
      if (_month == 12) {
        _year++;
        _month = 1;
      } else {
        _month++;
      }
    });
  }

  void _openMemo(int index) {
    final controller = TextEditingController(text: _currentData.memos[index] ?? '');
    final focusNode = FocusNode();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: kBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          focusNode.requestFocus();
        });
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_generateDates(_year, _month)[index]} 메모',
                style: const TextStyle(
                  fontFamily: 'NanumAmSeuTeReuDam',
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: controller,
                focusNode: focusNode,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: '메모를 입력하세요',
                  hintStyle: const TextStyle(
                    fontFamily: 'NanumAmSeuTeReuDam',
                    color: Colors.black38,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: kBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: kBorder, width: 2),
                  ),
                ),
                style: const TextStyle(
                  fontFamily: 'NanumAmSeuTeReuDam',
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('취소',
                        style: TextStyle(
                          fontFamily: 'NanumAmSeuTeReuDam',
                          color: Colors.black54,
                        )),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kBorder,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      final text = controller.text.trim();
                      setState(() {
                        _currentData.memos[index] = text.isEmpty ? null : text;
                      });
                      Navigator.pop(ctx);
                    },
                    child: const Text('저장',
                        style: TextStyle(fontFamily: 'NanumAmSeuTeReuDam')),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openTimer(int rowIndex, bool isStudy, {required bool isPast}) async {
    final dates = _generateDates(_year, _month);
    final date = dates[rowIndex];
    final category = isStudy ? '공부' : '운동';

    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => isPast
            ? ManualInputScreen(date: date, category: category)
            : TimerScreen(date: date, category: category),
      ),
    );
    if (result != null) {
      setState(() {
        if (isStudy) {
          _currentData.studyTimes[rowIndex] = result;
        } else {
          _currentData.exerciseTimes[rowIndex] = result;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dates = _generateDates(_year, _month);
    final data = _currentData;
    final isPastMonth = _year < now.year || (_year == now.year && _month < now.month);

    return Scaffold(
      backgroundColor: kBackground,
      endDrawer: Drawer(
        backgroundColor: kBackground,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 24, 24, 12),
                child: StrokedText(
                  '메뉴',
                  strokeWidth: 0.8,
                  strokeColor: Colors.black,
                  style: TextStyle(
                    fontFamily: 'NanumBaegEuiEuiCeonSa',
                    fontSize: 30,
                    color: Colors.black,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.bar_chart_rounded, color: kBorder, size: 28),
                title: const Text(
                  '한달 통계',
                  style: TextStyle(
                    fontFamily: 'NanumAmSeuTeReuDam',
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StatsScreen(
                        allData: _allData,
                        initialYear: _year,
                        initialMonth: _month,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 헤더: 월 이동 + 햄버거
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.chevron_left, size: 28,
                        color: _canGoPrev ? Colors.black : Colors.black26),
                    onPressed: _canGoPrev ? _prevMonth : null,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 4),
                  StrokedText(
                    _monthNames[_month],
                    strokeWidth: 0.8,
                    strokeColor: Colors.black,
                    style: const TextStyle(
                      fontFamily: 'NanumBaegEuiEuiCeonSa',
                      fontSize: 34,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1.48,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$_year',
                    style: const TextStyle(
                      fontFamily: 'NanumAmSeuTeReuDam',
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.chevron_right, size: 28,
                        color: _isCurrentMonth ? Colors.black26 : Colors.black),
                    onPressed: _isCurrentMonth ? null : _nextMonth,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  Builder(
                    builder: (ctx) => IconButton(
                      icon: const Icon(Icons.menu, size: 28),
                      onPressed: () => Scaffold.of(ctx).openEndDrawer(),
                    ),
                  ),
                ],
              ),
            ),
            // 카테고리 헤더 + 날짜 목록 (가로 스크롤)
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 516,
                  child: Column(
                    children: [
                      // 카테고리 헤더
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                        child: Row(
                          children: const [
                            SizedBox(width: 72),
                            SizedBox(
                              width: 100,
                              child: Text(
                                '공부',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'NanumAmSeuTeReuDam',
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            SizedBox(width: 6),
                            SizedBox(
                              width: 100,
                              child: Text(
                                '운동',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'NanumAmSeuTeReuDam',
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            SizedBox(width: 6),
                            SizedBox(
                              width: 200,
                              child: Text(
                                '메모',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'NanumAmSeuTeReuDam',
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // 날짜 목록 (주 단위 구분선)
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          children: () {
                            final offset = DateTime(_year, _month, 1).weekday - 1;
                            final List<Widget> result = [];
                            int curWeek = -1;
                            final List<Widget> curRows = [];

                            void flush() {
                              if (curRows.isEmpty) return;
                              result.add(Column(children: List.from(curRows)));
                              curRows.clear();
                            }

                            for (int index = 0; index < dates.length; index++) {
                              final weekGroup = (index + offset) ~/ 7;
                              if (weekGroup != curWeek) {
                                flush();
                                if (curWeek != -1) {
                                  // 날짜 열(72px)에서만 끝나는 구분선
                                  result.add(Divider(
                                    height: 6,
                                    thickness: 1,
                                    indent: 16,
                                    endIndent: 16,
                                    color: kBorder.withValues(alpha: 0.45),
                                  ));
                                }
                                curWeek = weekGroup;
                              }
                              final isToday = _isCurrentMonth && index == now.day - 1;
                              final isPast = isPastMonth || (_isCurrentMonth && index < now.day - 1);
                              curRows.add(
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 16),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 72,
                                        child: Text(
                                          dates[index],
                                          style: TextStyle(
                                            fontFamily: 'NanumAmSeuTeReuDam',
                                            fontSize: 16,
                                            fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                                            color: isToday ? kBorder : Colors.black,
                                          ),
                                        ),
                                      ),
                                      _TimeCell(
                                        time: data.studyTimes[index],
                                        isPast: isPast,
                                        isToday: isToday,
                                        onTap: () => _openTimer(index, true, isPast: isPast),
                                      ),
                                      const SizedBox(width: 6),
                                      _TimeCell(
                                        time: data.exerciseTimes[index],
                                        isPast: isPast,
                                        isToday: isToday,
                                        onTap: () => _openTimer(index, false, isPast: isPast),
                                      ),
                                      const SizedBox(width: 6),
                                      _MemoCell(
                                        memo: data.memos[index],
                                        isToday: isToday,
                                        onTap: () => _openMemo(index),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }
                            flush();
                            return result;
                          }(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeCell extends StatelessWidget {
  const _TimeCell({
    this.time,
    required this.onTap,
    required this.isPast,
    required this.isToday,
  });

  final String? time;
  final VoidCallback onTap;
  final bool isPast;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final bool filled = time != null;
    // 과거 미기록만 kHighlight, 입력된 칸은 항상 흰색
    final bool showHighlight = isPast && !filled;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 32,
        decoration: BoxDecoration(
          color: showHighlight ? kHighlight : Colors.white,
          border: Border.all(
            color: kBorder,
            width: isToday ? 2.0 : 1.0,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        alignment: Alignment.center,
        child: filled
            ? Text(
                MonthData.formatForDisplay(MonthData.parseSeconds(time!)),
                style: const TextStyle(
                  fontFamily: 'NanumAmSeuTeReuDam',
                  fontSize: 16,
                  color: Colors.black,
                ),
              )
            : (!isPast
                ? const Icon(Icons.add, size: 16, color: kBorder)
                : null),
      ),
    );
  }
}

class _MemoCell extends StatelessWidget {
  const _MemoCell({
    this.memo,
    required this.isToday,
    required this.onTap,
  });

  final String? memo;
  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool filled = memo != null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: kBorder,
            width: isToday ? 2.0 : 1.0,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        alignment: filled ? Alignment.centerLeft : Alignment.center,
        padding: filled ? const EdgeInsets.symmetric(horizontal: 6) : EdgeInsets.zero,
        child: filled
            ? Text(
                memo!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'NanumAmSeuTeReuDam',
                  fontSize: 16,
                  color: Colors.black,
                ),
              )
            : const Icon(Icons.add, size: 16, color: kBorder),
      ),
    );
  }
}
