# SosinColors (ThemeExtension)

`SosinColors`는 디자인 시스템에서 일관된 색상을 유지하면서 서비스(밥한끼, Aurora 등)별로 고유한 컬러로 스위칭할 수 있도록 도와주는 `ThemeExtension`입니다.

## 속성 (Properties)

| 파라미터명 | 타입 | 설명 |
|---|---|---|
| `primary` | `Color` | 메인 브랜드 컬러 (버튼, 하이라이트 등 기본 액션에 사용) |
| `secondary` | `Color` | 서브 브랜드 액센트 컬러 |
| `surface` | `Color` | 컨테이너 위젯(카드, 앱바, 스캐폴드) 등의 주로 배경이 되는 색상 |
| `error` | `Color` | 실패, 삭제, 경고 등에 접근할 때 사용되는 빨간 계통 색상 |
| `text` | `Color` | 기본 텍스트에 적용되는 색상 |

## 사용 예제

컴포넌트 개발시나, 특수한 색상을 직접 꺼내서 써야할 때 아래와 같이 사용합니다.

```dart
final sosinColors = Theme.of(context).extension<SosinColors>();

// 꺼내어 사용
Container(
  color: sosinColors?.primary,
  child: Text(
    '브랜드 컬러 텍스트',
    style: TextStyle(color: sosinColors?.text),
  ),
);
```
