import 'package:flutter/material.dart';
import 'package:sosin_ui/sosin_ui.dart';
import '../widgets/story_section.dart';

class AtomsStory extends StatefulWidget {
  const AtomsStory({super.key});

  @override
  State<AtomsStory> createState() => _AtomsStoryState();
}

class _AtomsStoryState extends State<AtomsStory> {
  bool _primaryLoading = false;
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      children: [
        // ── SosinButton ──────────────────────────────────────────
        StorySection(
          title: 'SosinButton',
          description: 'primary / outline / ghost 세 가지 타입. 클릭 시 scale 0.96 애니메이션.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SosinButton(
                label: 'Primary Button',
                type: SosinButtonType.primary,
                isLoading: _primaryLoading,
                onPressed: () async {
                  setState(() => _primaryLoading = true);
                  await Future.delayed(const Duration(seconds: 2));
                  if (mounted) setState(() => _primaryLoading = false);
                },
              ),
              const SizedBox(height: 12),
              SosinButton(
                label: 'Outline Button',
                type: SosinButtonType.outline,
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              SosinButton(
                label: 'Ghost Button',
                type: SosinButtonType.ghost,
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              const SosinButton(
                label: 'Disabled Button',
                type: SosinButtonType.primary,
                onPressed: null,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // ── SosinTextField ──────────────────────────────────────
        StorySection(
          title: 'SosinTextField',
          description: 'slate-200 기본 테두리, 포커스 시 primary 컬러 하이라이트.',
          child: Column(
            children: [
              SosinTextField(
                controller: _textController,
                hintText: '이름을 입력하세요',
              ),
              const SizedBox(height: 12),
              SosinTextField(
                hintText: '비밀번호를 입력하세요',
                obscureText: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // ── SosinBadge ──────────────────────────────────────────
        StorySection(
          title: 'SosinBadge',
          description: 'StadiumBorder 형태의 둥근 텍스트 레이블.',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              const SosinBadge(text: '기본 배지'),
              SosinBadge(
                text: '커스텀 컬러',
                backgroundColor: const Color(0xFF1E293B).withOpacity(0.1),
                textColor: const Color(0xFF1E293B),
              ),
              const SosinBadge(text: '신규'),
              const SosinBadge(text: '인기'),
              SosinBadge(
                text: '이벤트',
                backgroundColor: Colors.redAccent.withOpacity(0.1),
                textColor: Colors.redAccent,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
