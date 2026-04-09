import 'package:flutter/material.dart';

/// Sosin 디자인 시스템의 커스텀 색상 테마 (ThemeExtension)
///
/// 서비스마다 다른 색상을 주입하되, 동일한 속성명으로 접근할 수 있도록 일관성을 보장합니다.
/// 사용 예: Theme.of(context).extension<SosinColors>()?.primary
class SosinColors extends ThemeExtension<SosinColors> {
  final Color primary;
  final Color secondary;
  final Color surface;
  final Color error;
  final Color text;

  const SosinColors({
    required this.primary,
    required this.secondary,
    required this.surface,
    required this.error,
    required this.text,
  });

  @override
  ThemeExtension<SosinColors> copyWith({
    Color? primary,
    Color? secondary,
    Color? surface,
    Color? error,
    Color? text,
  }) {
    return SosinColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      surface: surface ?? this.surface,
      error: error ?? this.error,
      text: text ?? this.text,
    );
  }

  @override
  ThemeExtension<SosinColors> lerp(
      covariant ThemeExtension<SosinColors>? other, double t) {
    if (other is! SosinColors) {
      return this;
    }
    return SosinColors(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      error: Color.lerp(error, other.error, t) ?? error,
      text: Color.lerp(text, other.text, t) ?? text,
    );
  }
}
