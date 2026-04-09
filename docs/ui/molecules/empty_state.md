# SosinEmptyState

리스트 검색 결과가 없거나 정보가 부족할 때 중앙 정렬된 포맷으로 가이드하는 통합 화면입니다. Sosin UI의 표준 여백을 이용해 아이콘, 안내문, 버튼을 그립니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `icon` | `IconData` | - | O | 최상단에 아주 크게 노출될 회색 아이콘입니다. |
| `title` | `String` | - | O | 굵고 크게 표시되는 빈 화면 메인 안내(제목) |
| `description` | `String` | - | O | 아래에 약간 투명한 색으로 표시되는 서브 가이드 문구 |
| `actionButton` | `Widget?` | `null` | X | 유저가 빈 화면에서 벗어나 액션을 취할 수 있도록 유도하는 버튼 영역. 보통 `SosinButton`을 넘깁니다. |

## 사용 예제

```dart
SosinEmptyState(
  icon: Icons.inventory_2_outlined,
  title: '내역이 없습니다',
  description: '새로운 항목을 추가해 서비스를 이용해보세요.',
  actionButton: SosinButton(
    label: '추가하기',
    onPressed: () {},
  ),
)
```
