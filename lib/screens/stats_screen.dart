import 'package:flutter/material.dart';
import '../models/month_data.dart';
import '../widgets/stroked_text.dart';

const List<String> _monthNames = [
  '',
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

// 메시지 세트: (공부↑ 운동↑), (공부↑ 운동↓), (공부↓ 운동↑), (공부↓ 운동↓), (첫달)
const _msgs = {
  'both_up': [
    '지난 달보다 더 단단해진 하루하루였어요. 공부도, 몸도 함께 키워낸 이 시간이 절대 배신하지 않을 거예요. 정말 잘 해냈어요.',
    '쉽지 않았을 텐데, 끝까지 해낸 거잖아요. 공부도 운동도 모두 늘어난 이번 달, 스스로를 꼭 칭찬해줬으면 해요.',
    '이번 달의 나는 진짜 대단했어요. 지치는 날도 있었겠지만 그 모든 날을 버텨낸 당신이 여기 있잖아요. 다음 달도 믿어요.',
    '공부하고, 운동하고, 그러면서도 기록까지 남긴 당신. 그 성실함이 언젠가 반드시 빛날 거예요. 오늘도 수고 많았어요.',
    '두 가지 모두 성장했다는 건 그만큼 자신을 놓지 않았다는 거예요. 그 노력, 진심으로 응원해요.',
    '공부도 운동도, 어느 것 하나 쉬운 게 없었을 텐데 둘 다 해냈잖아요. 이런 당신이 진짜 대단하고, 진짜 예뻐요.',
  ],
  'study_up': [
    '이번 달은 머리를 정말 열심히 굴렸네요. 쌓인 지식은 사라지지 않아요. 다음 달엔 몸도 조금 더 챙겨주면 어떨까요?',
    '공부 시간이 늘었다는 건 그만큼 자신에게 투자했다는 거예요. 멋져요. 운동도 조금씩 곁에 두면 훨씬 더 오래 달릴 수 있을 거예요.',
    '배우는 걸 놓지 않은 한 달이었어요. 그 꾸준함이 진짜 힘이에요. 다음 달엔 몸도 함께 챙겨서 더 단단한 나를 만들어봐요.',
    '공부로 가득 채운 한 달, 수고했어요. 단단한 머리 위에 건강한 몸까지 더해지면 당신은 정말 무서울 것 같아요.',
    '지식을 쌓는다는 건 미래의 나를 위한 가장 큰 선물이에요. 이번 달도 그 선물을 놓지 않은 당신, 정말 대견해요.',
  ],
  'exercise_up': [
    '몸을 이렇게 꾸준히 움직인 한 달, 정말 대단해요. 체력이 쌓이면 모든 게 조금씩 더 쉬워지거든요.',
    '운동을 이만큼 챙긴 자신을 칭찬해줘요. 건강한 몸이 있어야 오래 달릴 수 있으니까요. 다음 달엔 공부도 조금 더 보태봐요, 응원할게요.',
    '이번 달 몸은 정말 잘 돌봤어요. 그 에너지를 공부에도 조금만 나눠주면 어떨까요? 분명 할 수 있어요.',
    '꾸준히 움직인 당신의 하루하루가 쌓여 지금의 체력이 됐을 거예요. 다음 달엔 공부도 함께 그렇게 쌓아봐요.',
    '몸을 챙기는 사람이 결국 멀리 가더라고요. 이번 달 그 선택을 한 당신이 자랑스러워요.',
  ],
  'both_down': [
    '이번 달은 좀 많이 지쳤나요? 괜찮아요. 쉬는 것도 용기가 필요한 일이에요. 다음 달의 당신은 분명 더 단단해져 있을 거예요.',
    '모든 달이 완벽할 순 없잖아요. 그냥 버텨낸 것만으로도 이미 충분히 잘 한 거예요. 조금 쉬고, 다시 시작해봐요.',
    '기록이 줄었다고 실망하지 마요. 힘든 날에도 앱을 열었다는 것 자체가 포기하지 않았다는 증거잖아요. 그걸로 충분해요.',
    '누구에게나 그런 달이 있어요. 내 속도대로, 내 방식대로 가도 괜찮아요. 다음 달엔 딱 하나만 더 해봐요. 조금씩이면 충분해요.',
    '쉬어간 것도 당신의 선택이었을 거예요. 자신을 너무 몰아붙이지 마요. 다시 걷기 시작하면, 뛰는 날도 곧 올 거니까요.',
    '완벽하지 않아도 괜찮아요. 이렇게 기록을 들여다보는 것 자체가 이미 포기하지 않은 거예요. 그 마음, 꼭 붙잡아줘요.',
  ],
  'first_month': [
    '첫 발을 내딛었어요. 사실 시작하는 게 제일 어렵거든요. 그걸 해낸 당신, 앞으로가 정말 기대돼요.',
  ],
};

String _pickMessage(String key, int seed) {
  final list = _msgs[key]!;
  return list[seed % list.length];
}

class StatsScreen extends StatefulWidget {
  const StatsScreen({
    super.key,
    required this.allData,
    required this.initialYear,
    required this.initialMonth,
  });

  final Map<String, MonthData> allData;
  final int initialYear;
  final int initialMonth;

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  late int _year;
  late int _month;

  @override
  void initState() {
    super.initState();
    _year = widget.initialYear;
    _month = widget.initialMonth;
  }

  MonthData get _data =>
      widget.allData['$_year-$_month'] ?? MonthData(year: _year, month: _month);

  MonthData get _prevData {
    final py = _month == 1 ? _year - 1 : _year;
    final pm = _month == 1 ? 12 : _month - 1;
    return widget.allData['$py-$pm'] ?? MonthData(year: py, month: pm);
  }

  bool get _hasPrevData => _prevData.hasData;

  ({int year, int month})? get _earliestDataMonth {
    int? minVal, minYear, minMonth;
    for (final entry in widget.allData.entries) {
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
    if (earliest == null) return false;
    return _year * 12 + _month > earliest.year * 12 + earliest.month;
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

  bool get _isCurrentMonth {
    final now = DateTime.now();
    return _year == now.year && _month == now.month;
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

  // 차이를 "X시간 Y분" 또는 "Y분" 문자열로
  String _diffLabel(int diffSec) {
    final abs = diffSec.abs();
    final h = abs ~/ 3600;
    final m = (abs % 3600) ~/ 60;
    if (h > 0 && m > 0) return '$h시간 $m분';
    if (h > 0) return '$h시간';
    if (m > 0) return '$m분';
    return '$abs초';
  }

  @override
  Widget build(BuildContext context) {
    final data = _data;
    final prev = _prevData;
    final studyDiff = data.totalStudySeconds - prev.totalStudySeconds;
    final exerciseDiff = data.totalExerciseSeconds - prev.totalExerciseSeconds;
    final isFirstMonth = !_hasPrevData;

    // 메시지 선택
    String msgKey;
    if (isFirstMonth) {
      msgKey = 'first_month';
    } else if (studyDiff >= 0 && exerciseDiff >= 0) {
      msgKey = 'both_up';
    } else if (studyDiff >= 0 && exerciseDiff < 0) {
      msgKey = 'study_up';
    } else if (studyDiff < 0 && exerciseDiff >= 0) {
      msgKey = 'exercise_up';
    } else {
      msgKey = 'both_down';
    }
    final message = _pickMessage(msgKey, _year * 12 + _month);

    return Scaffold(
      backgroundColor: const Color(0xFFD0F3ED),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상단 바
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 16, 0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const StrokedText(
                      '한달 통계',
                      strokeWidth: 0.8,
                      strokeColor: Colors.black,
                      style: TextStyle(
                        fontFamily: 'NanumBaegEuiEuiCeonSa',
                        fontSize: 30,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              // 월 네비게이션
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(Icons.chevron_left, size: 28,
                          color: _canGoPrev ? Colors.black : Colors.black26),
                      onPressed: _canGoPrev ? _prevMonth : null,
                    ),
                    Text(
                      '${_monthNames[_month]} $_year',
                      style: const TextStyle(
                        fontFamily: 'NanumAmSeuTeReuDam',
                        fontSize: 22,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.chevron_right, size: 28,
                          color: _isCurrentMonth ? Colors.black26 : Colors.black),
                      onPressed: _isCurrentMonth ? null : _nextMonth,
                    ),
                  ],
                ),
              ),
              // 통계 카드 4개
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            label: '총 공부시간',
                            value: MonthData.formatSeconds(data.totalStudySeconds),
                            icon: Icons.menu_book_rounded,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _StatCard(
                            label: '총 운동시간',
                            value: MonthData.formatSeconds(data.totalExerciseSeconds),
                            icon: Icons.fitness_center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            label: '총 공부 일수',
                            value: '${data.studyDays}일',
                            icon: Icons.calendar_today,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _StatCard(
                            label: '총 운동 일수',
                            value: '${data.exerciseDays}일',
                            icon: Icons.directions_run,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              // 요약 섹션
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.75),
                    border: Border.all(color: const Color(0xFF12AFCB)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '요약',
                        style: TextStyle(
                          fontFamily: 'NanumBaegEuiEuiCeonSa',
                          fontSize: 22,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (!isFirstMonth) ...[
                        _DiffRow(
                          icon: Icons.menu_book_rounded,
                          label: '공부',
                          diff: studyDiff,
                          diffLabel: _diffLabel(studyDiff),
                        ),
                        const SizedBox(height: 8),
                        _DiffRow(
                          icon: Icons.fitness_center,
                          label: '운동',
                          diff: exerciseDiff,
                          diffLabel: _diffLabel(exerciseDiff),
                        ),
                        const SizedBox(height: 16),
                      ],
                      Text(
                        message,
                        style: const TextStyle(
                          fontFamily: 'NanumAmSeuTeReuDam',
                          fontSize: 16,
                          color: Colors.black87,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _DiffRow extends StatelessWidget {
  const _DiffRow({
    required this.icon,
    required this.label,
    required this.diff,
    required this.diffLabel,
  });

  final IconData icon;
  final String label;
  final int diff; // seconds
  final String diffLabel;

  @override
  Widget build(BuildContext context) {
    final isUp = diff >= 0;
    final color = isUp ? const Color(0xFF1B6871) : const Color(0xFFDB1B30);
    final arrow = isUp ? '▲' : '▼';
    final verb = isUp ? '더 $label했어요' : '덜 $label했어요';

    return Row(
      children: [
        Icon(icon, color: const Color(0xFF12AFCB), size: 20),
        const SizedBox(width: 8),
        Text(
          '전달보다  ',
          style: const TextStyle(
            fontFamily: 'NanumAmSeuTeReuDam',
            fontSize: 15,
            color: Colors.black54,
          ),
        ),
        Text(
          '$arrow $diffLabel',
          style: TextStyle(
            fontFamily: 'NanumAmSeuTeReuDam',
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          '  $verb',
          style: const TextStyle(
            fontFamily: 'NanumAmSeuTeReuDam',
            fontSize: 15,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.75),
        border: Border.all(color: const Color(0xFF12AFCB)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF12AFCB), size: 30),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'NanumAmSeuTeReuDam',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'NanumAmSeuTeReuDam',
              fontSize: 15,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
