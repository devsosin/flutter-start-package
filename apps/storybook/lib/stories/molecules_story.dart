import 'package:flutter/material.dart';
import 'package:sosin_ui/sosin_ui.dart';
import '../widgets/story_section.dart';

class MoleculesStory extends StatefulWidget {
  const MoleculesStory({super.key});

  @override
  State<MoleculesStory> createState() => _MoleculesStoryState();
}

class _MoleculesStoryState extends State<MoleculesStory> {
  bool _showSkeleton = true;

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final primaryColor = sosinColors?.primary ?? Colors.blueAccent;
    final textColor = sosinColors?.text ?? Colors.black87;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      children: [
        // ── SosinCard ──────────────────────────────────────────
        StorySection(
          title: 'SosinCard',
          description: '곡률 12.0, 기본 패딩 16.0, 표준 BoxShadow가 적용된 컨테이너.',
          child: Column(
            children: [
              SosinCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: primaryColor, radius: 20, child: const Icon(Icons.restaurant, color: Colors.white, size: 18)),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('오늘의 한끼', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: textColor)),
                            Text('3분 전', style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.5))),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('브랜드 표준 곡률이 적용된 기본 카드 컴포넌트입니다. 내부에 어떤 위젯도 자유롭게 배치할 수 있습니다.', style: TextStyle(fontSize: 14, color: textColor.withOpacity(0.8), height: 1.5)),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: SosinCard(
                      child: Column(
                        children: [
                          Icon(Icons.people_outline, color: primaryColor, size: 28),
                          const SizedBox(height: 8),
                          Text('1,240', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: textColor)),
                          Text('활성 유저', style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.5))),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SosinCard(
                      child: Column(
                        children: [
                          Icon(Icons.star_outline, color: primaryColor, size: 28),
                          const SizedBox(height: 8),
                          Text('4.9', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: textColor)),
                          Text('평균 평점', style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.5))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // ── SosinSkeleton ──────────────────────────────────────
        StorySection(
          title: 'SosinSkeleton',
          description: 'shimmer 효과가 적용된 로딩 플레이스홀더. 토글로 결과와 비교 가능.',
          trailing: Switch.adaptive(
            value: _showSkeleton,
            activeColor: primaryColor,
            onChanged: (v) => setState(() => _showSkeleton = v),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _showSkeleton
                ? Column(
                    key: const ValueKey('skeleton'),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SosinCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const SosinSkeleton(width: 40, height: 40, borderRadius: 20),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: const [
                                      SosinSkeleton(height: 14, borderRadius: 6),
                                      SizedBox(height: 6),
                                      SosinSkeleton(width: 80, height: 12, borderRadius: 6),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const SosinSkeleton(height: 12, borderRadius: 6),
                            const SizedBox(height: 6),
                            const SosinSkeleton(height: 12, borderRadius: 6),
                            const SizedBox(height: 6),
                            const SosinSkeleton(width: 200, height: 12, borderRadius: 6),
                          ],
                        ),
                      ),
                    ],
                  )
                : SosinCard(
                    key: const ValueKey('content'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(backgroundColor: primaryColor, radius: 20, child: const Icon(Icons.person, color: Colors.white, size: 18)),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('김소신', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: textColor)),
                                Text('방금 전', style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.5))),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text('스켈레톤이 사라지고 실제 콘텐츠가 나타났습니다!', style: TextStyle(fontSize: 14, color: textColor.withOpacity(0.8))),
                      ],
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 24),

        // ── SosinEmptyState ──────────────────────────────────────
        StorySection(
          title: 'SosinEmptyState',
          description: '아이콘, 타이틀, 설명, 액션 버튼이 중앙 정렬된 빈 화면 컴포넌트.',
          child: SosinCard(
            child: SosinEmptyState(
              icon: Icons.inbox_outlined,
              title: '아직 내용이 없어요',
              description: '첫 번째 항목을 추가하여\n소신있는 시작을 해보세요.',
              actionButton: SosinButton(
                label: '+ 새로 추가하기',
                type: SosinButtonType.primary,
                onPressed: () {},
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
