import 'package:flutter/material.dart';
import 'package:sosin_ui/sosin_ui.dart';

class TemplatesStory extends StatelessWidget {
  const TemplatesStory({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SosinButton(
        label: 'Scaffold & AppBar 미리보기',
        type: SosinButtonType.primary,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const _TemplatePreviewPage(),
            ),
          );
        },
      ),
    );
  }
}

class _TemplatePreviewPage extends StatelessWidget {
  const _TemplatePreviewPage();

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final surfaceColor = sosinColors?.surface ?? Colors.white;

    return SosinScaffold(
      appBar: SosinAppBar(
        title: '템플릿 미리보기',
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: sosinColors?.text ?? Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SosinSection(
              title: '표준 섹션 레이아웃',
              trailing: TextButton(
                onPressed: () {},
                child: Text(
                  '더보기',
                  style: TextStyle(color: sosinColors?.primary ?? Colors.blueAccent),
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: SosinCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        '여기는 SosinSection 내부의 Body 입니다.',
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 16),
                      SosinButton(
                        label: '돌아가기',
                        type: SosinButtonType.primary,
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SosinSection(
              title: '두 번째 섹션',
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: sosinColors?.primary.withOpacity(0.1) ?? Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'SosinScaffold 및 SosinSection이 제공하는\n일관된 여백을 확인해 보세요.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: sosinColors?.text ?? Colors.black),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SosinButton(
          label: '하단 고정 버튼 영역',
          type: SosinButtonType.primary,
          onPressed: () {},
        ),
      ),
    );
  }
}
