# SosinButton

브랜드의 시각적 문법(곡률 12.0, 누를 때 축소 애니메이션, 기본 단위 간격 확보)이 반영된 Sosin UI의 핵심 상호작용 컴포넌트입니다.

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `label` | `String` | - | O | 버튼 내부에 표시될 텍스트입니다. |
| `onPressed` | `VoidCallback?` | - | O | 버튼 탭 시 실행할 콜백. `null` 할당 시 비활성화(Disabled) 상태가 됩니다. |
| `type` | `SosinButtonType` | `.primary` | X | 버튼의 시각적 스타일: `primary`(채워짐), `outline`(테두리), `ghost`(배경없음) 중 하나를 선택합니다. |
| `isLoading` | `bool` | `false` | X | `true`일 경우 텍스트 대신 `CircularProgressIndicator`가 렌더링되며 탭이 무시됩니다. |

## 사용 예제

```dart
SosinButton(
  label: '확인하기',
  type: SosinButtonType.primary,
  isLoading: false,
  onPressed: () {
    print('버튼 클릭됨!');
  },
)
```
