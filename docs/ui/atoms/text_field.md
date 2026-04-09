# SosinTextField

슬레이트 그레이 계통의 기본 테두리와 브랜드 `primary` 컬러로 포커스 테두리가 그려지는 커스텀 입력창입니다. 

## 파라미터 (Parameters)

| 파라미터명 | 타입 | 기본값 | 필수여부 | 설명 |
|---|---|---|---|---|
| `controller` | `TextEditingController?` | `null` | X | 텍스트 필드의 값을 조작하거나 이벤트를 받을 컨트롤러입니다. |
| `hintText` | `String?` | `null` | X | 입력창이 비어있을 때 표시되는 안내문구(Placeholder)입니다. |
| `obscureText` | `bool` | `false` | X | 텍스트 입력 문자를 숨길지에 대한 여부로, 비밀번호 입력 같은 곳에서 `true`로 씁니다. |
| `onChanged` | `ValueChanged<String>?` | `null` | X | 텍스트가 타이핑되어 바뀔 때마다 변경된 값을 전달하는 콜백입니다. |

## 사용 예제

```dart
SosinTextField(
  hintText: '이름을 입력하세요',
  onChanged: (text) {
    print('현재 입력값: $text');
  },
)
```
