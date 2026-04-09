import 'package:flutter/material.dart';
import '../../theme/colors.dart';

/// SosinSection: 제목(Title)과 본문(Body) 사이의 간격이 표준화된 섹션 컴포넌트
class SosinSection extends StatelessWidget {
  final String title;
  final Widget body;
  final Widget? trailing;

  const SosinSection({
    super.key,
    required this.title,
    required this.body,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final textColor = sosinColors?.text ?? Colors.black87;

    return Padding(
      // 섹션 간의 기본 여백 등은 사용할때 부모가 줄 수 있고, 여기선 내부 여백을 관리
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
          const SizedBox(height: 16.0), // 제목과 본문 사이의 표준화된 16.0 간격
          body,
        ],
      ),
    );
  }
}
