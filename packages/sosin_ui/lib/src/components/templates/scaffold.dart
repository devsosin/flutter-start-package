import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class SosinScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final bool useSafeArea;

  const SosinScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.backgroundColor,
    this.useSafeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final defaultBgColor = sosinColors?.surface ?? Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor ?? defaultBgColor,
      appBar: appBar,
      resizeToAvoidBottomInset: true, // 키보드 대응 
      body: useSafeArea ? SafeArea(child: body) : body,
      bottomNavigationBar: bottomNavigationBar != null 
          ? SafeArea(
              top: false, 
              child: bottomNavigationBar!,
            )
          : null,
    );
  }
}
