# SosinScaffold

일반적인 `Scaffold` 위젯을 브랜드 색상과 키보드 안전 설정 등으로 통일한 컨테이너입니다. 앱의 화면 단위(`Page`/`Screen`)의 제일 바깥쪽에 사용합니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `body` | `Widget` | - | O | 실제 그려질 페이지 본문입니다. |
| `appBar` | `PreferredSizeWidget?` | `null` | X | 상단 앱바로, 주로 `SosinAppBar`가 전달됩니다. |
| `bottomNavigationBar` | `Widget?` | `null` | X | 스크린 하단 고정 영역 혹은 네비게이션이 들어갑니다. 기본은 내부적으로 아이폰/안드로이드 하단 바를 피하도록(`SafeArea`) 설계되어 있습니다. |
| `backgroundColor` | `Color?` | `null` | X | 화면 백그라운드 색상. 없으면 테마의 `surface`를 따릅니다. |
| `useSafeArea` | `bool` | `true` | X | 본문(`body`)을 상단 노치, 상태 표시줄에서 벗어나게 감쌀 지 여부. `false`로 주면 화면 끝(엣지)에 맞닿습니다. |

## 사용 예제

```dart
SosinScaffold(
  appBar: SosinAppBar(title: '홈'),
  body: Center(child: Text('본문 내용')),
)
```
