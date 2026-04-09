# SosinBadge

`StadiumBorder`로 좌우측 테두리가 둥글게 파여있고, 짧은 텍스트(알림, 이벤트, 식별 등)를 표현하기 적합한 라벨 컴포넌트입니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `text` | `String` | - | O | 배지 내부에 표시할 단어나 짧은 구문 |
| `backgroundColor` | `Color?` | `primary 컬러 10% 불투명도` | X | 배지의 백그라운드 컬러. 미입력 시 `primary` 기반으로 자동 생성됩니다. |
| `textColor` | `Color?` | `primary 컬러 원본` | X | 배지 폰트의 속성 컬러를 지정합니다. 미입력 시 `primary`가 강제됩니다. |

## 사용 예제

```dart
// 기본 primary 브랜드 컬러가 들어간 배지
SosinBadge(
  text: 'NEW'
)

// 커스텀하게 빨간색으로 넣어야 하는 경우
SosinBadge(
  text: 'EVENT',
  backgroundColor: Colors.red.withOpacity(0.1),
  textColor: Colors.red,
)
```
