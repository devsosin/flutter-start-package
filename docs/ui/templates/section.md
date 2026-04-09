# SosinSection

화면 본문(Body) 내부에서 데이터를 성격대로 묶기 위한 섹션 단위 컨테이너입니다.
섹션 레이아웃 안은 규격화된 수평/수직 패딩이 적용되어 모든 자식 요소가 가지런하게 보여집니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `title` | `String` | - | O | 섹션을 나타내는 좌측 상단 큰 제목입니다. |
| `body` | `Widget` | - | O | 섹션 제목 묶음 내부에 그려질 대상 위젯입니다. 제목과의 세로 사이 여백은 16.0으로 내부 고정되어 있습니다. |
| `trailing` | `Widget?` | `null` | X | `title`과 나란히 우측에 그려지는 액션 버튼입니다. 주로 "더보기" 혹은 필터가 들어갑니다. |

## 사용 예제

```dart
SosinSection(
  title: '베스트 아이템',
  trailing: TextButton(
    child: Text('전체 보기'),
    onPressed: () {},
  ),
  body: SosinCard(
    child: Text('아이템 리스트...'),
  ),
)
```
