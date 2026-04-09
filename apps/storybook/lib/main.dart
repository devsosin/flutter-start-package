import 'package:flutter/material.dart';
import 'package:sosin_ui/sosin_ui.dart';

import 'stories/atoms_story.dart';
import 'stories/molecules_story.dart';
import 'stories/templates_story.dart';

void main() {
  runApp(const StorybookApp());
}

class StorybookApp extends StatefulWidget {
  const StorybookApp({super.key});

  @override
  State<StorybookApp> createState() => _StorybookAppState();
}

class _StorybookAppState extends State<StorybookApp> {
  // 두 가지 서비스 테마 (밥한끼 / Aurora)를 토글해볼 수 있음
  bool _isAurora = false;

  static const SosinColors _babColors = SosinColors(
    primary: Color(0xFFE85C33),   // 밥한끼: 따뜻한 오렌지-레드
    secondary: Color(0xFFF5A623),
    surface: Color(0xFFFFFFFF),
    error: Color(0xFFD32F2F),
    text: Color(0xFF1A1A1A),
  );

  static const SosinColors _auroraColors = SosinColors(
    primary: Color(0xFF6C4EF2),   // Aurora: 보라 계열
    secondary: Color(0xFF50E3C2),
    surface: Color(0xFFFFFFFF),
    error: Color(0xFFD32F2F),
    text: Color(0xFF1A1A1A),
  );

  @override
  Widget build(BuildContext context) {
    final currentTheme = _isAurora ? _auroraColors : _babColors;
    return MaterialApp(
      title: 'Sosin UI Storybook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _isAurora ? const Color(0xFF6C4EF2) : const Color(0xFFE85C33),
        ),
        fontFamily: 'Pretendard',
        extensions: [currentTheme],
      ),
      home: StorybookHome(
        isAurora: _isAurora,
        onToggleTheme: () => setState(() => _isAurora = !_isAurora),
      ),
    );
  }
}

class StorybookHome extends StatefulWidget {
  final bool isAurora;
  final VoidCallback onToggleTheme;

  const StorybookHome({
    super.key,
    required this.isAurora,
    required this.onToggleTheme,
  });

  @override
  State<StorybookHome> createState() => _StorybookHomeState();
}

class _StorybookHomeState extends State<StorybookHome> {
  int _selectedIndex = 0;

  final List<({String label, IconData icon, Widget page})> _tabs = const [
    (label: 'Atoms', icon: Icons.circle_outlined, page: AtomsStory()),
    (label: 'Molecules', icon: Icons.layers_outlined, page: MoleculesStory()),
    (label: 'Templates', icon: Icons.dashboard_outlined, page: TemplatesStory()),
  ];

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final primaryColor = sosinColors?.primary ?? Colors.blueAccent;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('S', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Sosin UI',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF1A1A1A)),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: ShapeDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: const StadiumBorder(),
              ),
              child: Text(
                'v1.0.0',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: primaryColor),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _ThemeToggleButton(
              isAurora: widget.isAurora,
              onToggle: widget.onToggleTheme,
              primaryColor: primaryColor,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFEEEEEE)),
        ),
      ),
      body: _tabs[_selectedIndex].page,
      bottomNavigationBar: _BottomNav(
        selectedIndex: _selectedIndex,
        tabs: _tabs.map((t) => (label: t.label, icon: t.icon)).toList(),
        onTap: (i) => setState(() => _selectedIndex = i),
        accentColor: primaryColor,
      ),
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  final bool isAurora;
  final VoidCallback onToggle;
  final Color primaryColor;

  const _ThemeToggleButton({required this.isAurora, required this.onToggle, required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.palette_outlined, size: 14, color: primaryColor),
            const SizedBox(width: 4),
            Text(
              isAurora ? 'Aurora' : '밥한끼',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int selectedIndex;
  final List<({String label, IconData icon})> tabs;
  final ValueChanged<int> onTap;
  final Color accentColor;

  const _BottomNav({
    required this.selectedIndex,
    required this.tabs,
    required this.onTap,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final isSelected = i == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: isSelected ? accentColor.withOpacity(0.1) : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(tabs[i].icon, color: isSelected ? accentColor : Colors.grey.shade400, size: 22),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      tabs[i].label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? accentColor : Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
