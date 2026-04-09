# 🚀 Sosin UI 디자인 시스템 가이드 (Agent Guide)

본 문서는 **Sosin 디자인 시스템(`sosin_ui`)**을 활용하여 앱을 개발하는 AI Agent 및 개발자를 위한 마스터 가이드입니다. 

## 🎨 앱 컬러 설정 (ThemeExtension)

Sosin UI는 서비스별로 컬러 테마를 동적으로 주입받기 위해 `ThemeExtension`인 `SosinColors`를 사용합니다.
앱 진입점(`MaterialApp`)에서 디자인 규격에 맞는 컬러를 주입해야 모든 컴포넌트가 정상적으로 렌더링됩니다.

```dart
import 'package:flutter/material.dart';
import 'package:sosin_ui/sosin_ui.dart';

MaterialApp(
  theme: ThemeData(
    extensions: const [
      SosinColors(
        primary: Color(0xFFE85C33), // 메인 브랜드 컬러
        secondary: Color(0xFFF5A623), // 보조 컬러
        surface: Color(0xFFFFFFFF), // 배경/카드 색상
        error: Color(0xFFD32F2F), // 에러 색상
        text: Color(0xFF1A1A1A), // 기본 텍스트 색상
      ),
    ],
  ),
  home: ...,
)
```

> **상세 정보**: [docs/ui/theme/colors.md](./theme/colors.md) 하위 참고

---

## 🧩 사용 가능한 컴포넌트 목록

각 컴포넌트에 대한 파라미터 및 구체적인 사용 예제는 아래 링크된 문서를 확인하세요. 

### 1. Atoms (최소 단위)
- **[SosinButton](./atoms/button.md)**: 클릭 시 축소 애니메이션을 제공하는 3가지 타입(primary, outline, ghost)의 버튼.
- **[SosinTextField](./atoms/text_field.md)**: 입력 시 primary 하이라이팅을 제공하는 표준 입력창.
- **[SosinBadge](./atoms/badge.md)**: 알림, 태그 표시에 사용하는 둥근 형태(StadiumBorder)의 라벨.

### 2. Molecules (결합 단위 & 상태)
- **[SosinCard](./molecules/card.md)**: 표준 곡률(12.0)과 미세한 커스텀 그림자가 적용된 기본 컨테이너 래퍼.
- **[SosinSkeleton](./molecules/skeleton.md)**: 자체 보유한 투명도 펄스 애니메이션으로 로딩 상태를 직관적으로 표현하는 뼈대 컴포넌트.
- **[SosinEmptyState](./molecules/empty_state.md)**: 데이터가 비어있음을 보여줄 수 있는 중앙 정렬 아이콘/텍스트/버튼 컴포넌트.

### 3. Templates (레이아웃 뼈대)
- **[SosinScaffold](./templates/scaffold.md)**: 브랜드 배경색, 안전영역(SafeArea), 키보드 포커싱 방어가 캡슐화된 뷰어베이스.
- **[SosinAppBar](./templates/app_bar.md)**: 브랜드 타이포그래피와 백버튼이 내장된 헤더 네비게이션.
- **[SosinSection](./templates/section.md)**: 섹션별 구역 타이틀, 본문 배치의 상하좌우 여백을 강제하는 컨테이너.
