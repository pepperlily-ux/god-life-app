import 'dart:async';
import 'package:flutter/material.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({
    super.key,
    required this.date,
    required this.category,
  });

  final String date;
  final String category;

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int _seconds = 0;
  bool _running = false;
  Timer? _timer;

  void _toggleTimer() {
    setState(() {
      _running = !_running;
      if (_running) {
        _timer = Timer.periodic(const Duration(seconds: 1), (_) {
          setState(() => _seconds++);
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  void _register() {
    _timer?.cancel();
    Navigator.of(context).pop(_formatTime());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime() {
    final h = _seconds ~/ 3600;
    final m = (_seconds % 3600) ~/ 60;
    final s = _seconds % 60;

    if (h > 0) {
      return '$h시간 $m분 $s초';
    } else if (m > 0) {
      return '$m분 $s초';
    } else {
      return '$s초';
    }
  }

  String _formatDisplay() {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m : $s';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 배경 이미지
          Image.asset(
            'assets/timerbg.png',
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Column(
              children: [
                // 상단 바
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Text(
                        '${widget.date}  ·  ${widget.category}',
                        style: const TextStyle(
                          fontFamily: 'NanumBaegEuiEuiCeonSa',
                          fontSize: 24,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // 타이머 카드
                Container(
                  width: 300,
                  height: 174,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.8),
                    border: Border.all(color: const Color(0xFF12AFCB)),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _formatDisplay(),
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2.2,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // 버튼
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 144,
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _running
                              ? const Color(0xFFDB1B30)
                              : const Color(0xFF12AFCB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _toggleTimer,
                        child: Text(
                          _running ? '일시중지' : (_seconds > 0 ? '계속' : '시작'),
                          style: const TextStyle(
                            fontFamily: 'NanumAmSeuTeReuDam',
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 144,
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1B6871),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _seconds > 0 ? _register : null,
                        child: const Text(
                          '등록',
                          style: TextStyle(
                            fontFamily: 'NanumAmSeuTeReuDam',
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
