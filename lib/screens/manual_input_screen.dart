import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ManualInputScreen extends StatefulWidget {
  const ManualInputScreen({
    super.key,
    required this.date,
    required this.category,
  });

  final String date;
  final String category;

  @override
  State<ManualInputScreen> createState() => _ManualInputScreenState();
}

class _ManualInputScreenState extends State<ManualInputScreen> {
  final _hourCtrl = TextEditingController();
  final _minCtrl = TextEditingController();
  final _secCtrl = TextEditingController();

  String? _errorText;

  void _submit() {
    final h = int.tryParse(_hourCtrl.text) ?? 0;
    final m = int.tryParse(_minCtrl.text) ?? 0;
    final s = int.tryParse(_secCtrl.text) ?? 0;

    if (h == 0 && m == 0 && s == 0) {
      setState(() => _errorText = '시간을 입력해주세요');
      return;
    }

    String result = '';
    if (h > 0) result += '$h시간 ';
    if (m > 0) result += '$m분 ';
    if (s > 0) result += '$s초';
    Navigator.of(context).pop(result.trim());
  }

  @override
  void dispose() {
    _hourCtrl.dispose();
    _minCtrl.dispose();
    _secCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFD0F3ED), Color(0xFF9EE6D9)],
          ),
        ),
        child: SafeArea(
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
              // 안내 메시지 카드
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.85),
                    border: Border.all(color: const Color(0xFF12AFCB)),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        '잠깐!',
                        style: TextStyle(
                          fontFamily: 'NanumBaegEuiEuiCeonSa',
                          fontSize: 28,
                          color: Color(0xFF12AFCB),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '입력을 깜빡하셨나요?\n직접 시간을 입력해보세요.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'NanumAmSeuTeReuDam',
                          fontSize: 16,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      // 시간 입력 필드
                      Row(
                        children: [
                          _TimeField(controller: _hourCtrl, label: '시간'),
                          const SizedBox(width: 12),
                          _TimeField(controller: _minCtrl, label: '분'),
                          const SizedBox(width: 12),
                          _TimeField(controller: _secCtrl, label: '초'),
                        ],
                      ),
                      if (_errorText != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _errorText!,
                          style: const TextStyle(
                            fontFamily: 'NanumAmSeuTeReuDam',
                            fontSize: 13,
                            color: Color(0xFFDB1B30),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // 등록 버튼
              SizedBox(
                width: 300,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B6871),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _submit,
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
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimeField extends StatelessWidget {
  const _TimeField({required this.controller, required this.label});

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'NanumAmSeuTeReuDam',
              fontSize: 22,
              color: Colors.black,
            ),
            decoration: InputDecoration(
              hintText: '0',
              hintStyle: TextStyle(color: Colors.black26),
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: const Color(0xFF12AFCB), width: 1.5),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF12AFCB), width: 2),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'NanumAmSeuTeReuDam',
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
