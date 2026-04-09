# SosinCard

Sosin UI 브랜드에서 카드를 그릴 때 필드 기본 공통 곡률(`12.0`), 박스 섀도우(Elevate 처리) 등을 일괄 담당하는 래퍼(Wrapper) 컨테이너 컴포넌트입니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `child` | `Widget` | - | O | 카드 내부에 렌더링될 대상 위젯입니다. 보통 Column 또는 리스트를 줍니다. |
| `padding` | `EdgeInsetsGeometry` | `EdgeInsets.all(16.0)` | X | 카드 내부와 콘텐츠 사이의 간격 규격입니다. |

## 사용 예제

```dart
SosinCard(
  child: Column(
    children: [
      Text('카드 내용'),
    ],
  ),
)
```
