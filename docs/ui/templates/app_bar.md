# SosinAppBar

일반 `AppBar`에서 그림자(Elevation)를 제거하고 타이포그래피 규칙을 따르는 커스텀된 상단 탑 네비게이션 바입니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `title` | `String` | - | O | 화면 중앙 상단에 표시되는 타이틀 문자열입니다. |
| `actions` | `List<Widget>?` | `null` | X | 타이틀 우측에 붙일 액션 버튼(아이콘 류)들의 리스트입니다. |
| `showBackButton` | `bool` | `true` | X | 네비게이션 스택상 뒤로 갈 수 있는 좌측에 위치한 `<` 모양 백버튼 렌더 설정. 기본 노출합니다. |
| `onBackPressed` | `VoidCallback?` | `null` | X | 뒤로가기 버튼 클릭 여부를 인터셉트/오버라이드할 콜백 함수. 명시하지 않으면 단순히 `Navigator.pop`을 호출합니다. |

## 사용 예제

```dart
SosinAppBar(
  title: '알림 목록',
  showBackButton: true,
  actions: [
    IconButton(
      icon: Icon(Icons.check_circle_outline),
      onPressed: () {},
    ),
  ],
)
```
