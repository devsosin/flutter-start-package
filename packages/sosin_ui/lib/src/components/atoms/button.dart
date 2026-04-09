import 'package:flutter/material.dart';
import '../../theme/colors.dart';

/// SosinButton의 스타일 타입
enum SosinButtonType {
  primary,
  outline,
  ghost,
}

/// Sosin의 브랜드 시각적 문법(곡률 12.0, 클릭 시 0.96 scale down, 8단위 패딩)을 반영한 버튼
class SosinButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final SosinButtonType type;
  final bool isLoading;

  const SosinButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = SosinButtonType.primary,
    this.isLoading = false,
  });

  @override
  State<SosinButton> createState() => _SosinButtonState();
}

class _SosinButtonState extends State<SosinButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // 인터랙션: 클릭 시 0.96으로 축소되는 애니메이션 정의
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      _controller.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      _controller.reverse();
    }
  }

  void _handleTapCancel() {
    if (widget.onPressed != null && !widget.isLoading) {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. SosinColors 테마 익스텐션을 통해 현재 앱의 브랜드 색상을 가져옴
    final sosinColors = Theme.of(context).extension<SosinColors>();

    // 2. 색상이 주입되지 않았을 경우를 대비한 Fallback
    final primaryColor = sosinColors?.primary ?? Colors.blueAccent;
    final surfaceColor = sosinColors?.surface ?? Colors.white;
    final textColor = sosinColors?.text ?? Colors.black87;

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: widget.isLoading ? null : widget.onPressed,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: Container(
          // 8단위 그리드 시스템에 따른 세로 높이 기준 48.0 (8 * 6)
          height: 48.0,
          padding: const EdgeInsets.symmetric(horizontal: 24.0), // Spacing: 24.0
          decoration: _buildDecoration(primaryColor, surfaceColor),
          child: Center(
            child: widget.isLoading
                ? SizedBox(
                    width: 24.0,
                    height: 24.0,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        widget.type == SosinButtonType.primary
                            ? surfaceColor
                            : primaryColor,
                      ),
                    ),
                  )
                : Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: _getTextColor(primaryColor, surfaceColor, textColor),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildDecoration(Color primaryColor, Color surfaceColor) {
    // 코어 규칙 1: 모든 버튼/입력창의 곡률은 12.0
    final borderRadius = BorderRadius.circular(12.0);
    
    // 코어 규칙 2: Elevation 대신 미세한 BoxShadow 사용
    final defaultShadow = [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ];

    final bool isDisabled = widget.onPressed == null || widget.isLoading;

    if (isDisabled) {
      return BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: borderRadius,
        border: widget.type == SosinButtonType.outline
            ? Border.all(color: Colors.grey.shade400)
            : null,
      );
    }

    switch (widget.type) {
      case SosinButtonType.primary:
        return BoxDecoration(
          color: primaryColor,
          borderRadius: borderRadius,
          boxShadow: defaultShadow,
        );
      case SosinButtonType.outline:
        return BoxDecoration(
          color: Colors.transparent,
          borderRadius: borderRadius,
          border: Border.all(color: primaryColor, width: 1.5),
        );
      case SosinButtonType.ghost:
        return BoxDecoration(
          color: Colors.transparent,
          borderRadius: borderRadius,
        );
    }
  }

  Color _getTextColor(Color primaryColor, Color surfaceColor, Color defaultTextColor) {
    final bool isDisabled = widget.onPressed == null || widget.isLoading;
    if (isDisabled) {
      return Colors.grey.shade600;
    }

    switch (widget.type) {
      case SosinButtonType.primary:
        return surfaceColor; // Primary의 텍스트는 보통 배경색(흰색)
      case SosinButtonType.outline:
      case SosinButtonType.ghost:
        return primaryColor; // Outline, Ghost는 포인트 컬러 텍스트
    }
  }
}
