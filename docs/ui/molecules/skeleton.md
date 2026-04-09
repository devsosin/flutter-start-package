# SosinSkeleton

외부 Shimmer 패키지에 의존하지 않고 애니메이션 뼈대를 그리기 위해 내부 `AnimationController` 베이스로 작성된 컴포넌트입니다. 네트워크 통신 전 등 컴포넌트가 로딩될 때 스위치하여 보여줍니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `width` | `double` | `double.infinity` | X | 스켈레톤의 가로 폭입니다. 기본적으로 가능한 최대 폭을 채웁니다. |
| `height` | `double` | `20.0` | X | 스켈레톤의 높이입니다. |
| `borderRadius` | `double` | `12.0` | X | 스켈레톤 아이템의 곡률을 정합니다. 카드 자체면 `12.0`, 원형 프로필이면 `height/2`로 조절합니다. |

## 사용 예제

```dart
// 텍스트 블록 대용
SosinSkeleton(
  width: 120,
  height: 14,
  borderRadius: 4.0,
)
```
