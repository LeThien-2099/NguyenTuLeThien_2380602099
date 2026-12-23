import 'package:material_ui/material_ui.dart';

/// Bảng màu và thông số theo hệ thống thiết kế "Luyện Thi THPT"
/// (Tonal Minimalism — giấy ngà ấm & mực xanh rừng sâu).
abstract final class StudentColors {
  // Brand & semantic
  static const primary = Color(0xFF00452A);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFF1B5E3F);
  static const onPrimaryContainer = Color(0xFF93D5AE);

  static const success = Color(0xFF1B5E3F);
  static const onSuccess = Color(0xFFFFFFFF);
  static const successContainer = Color(0xFFAEF1C8);
  static const onSuccessContainer = Color(0xFF002112);

  static const warning = Color(0xFF904D00);
  static const onWarning = Color(0xFFFFFFFF);
  static const warningContainer = Color(0xFFFFDCC3);
  static const onWarningContainer = Color(0xFF2F1500);

  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF410002);

  // Tonal surfaces
  static const background = Color(0xFFFAF9F5);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const surfaceLow = Color(0xFFF4F4F0);
  static const surfaceContainer = Color(0xFFEFEEEA);
  static const surfaceHigh = Color(0xFFE9E8E4);
  static const surfaceHighest = Color(0xFFE3E2DF);
  static const surfaceVariant = Color(0xFFDBE5DC);

  // Ink & outlines
  static const onSurface = Color(0xFF1B1C1A);
  static const onSurfaceVariant = Color(0xFF404942);
  static const outline = Color(0xFF707972);
  static const outlineVariant = Color(0xFFBFC9C0);
}

abstract final class StudentRadii {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 9999;
}

abstract final class StudentSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pageMargin = 16;
  static const double maxContentWidth = 448;
}

const studentTabularFigures = [FontFeature.tabularFigures()];

ThemeData buildStudentTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: StudentColors.background,
    colorScheme: const ColorScheme.light(
      primary: StudentColors.primary,
      onPrimary: StudentColors.onPrimary,
      primaryContainer: StudentColors.primaryContainer,
      onPrimaryContainer: StudentColors.onPrimaryContainer,
      secondary: StudentColors.warning,
      onSecondary: StudentColors.onWarning,
      secondaryContainer: StudentColors.warningContainer,
      onSecondaryContainer: StudentColors.onWarningContainer,
      error: StudentColors.error,
      onError: StudentColors.onError,
      errorContainer: StudentColors.errorContainer,
      onErrorContainer: StudentColors.onErrorContainer,
      surface: StudentColors.background,
      onSurface: StudentColors.onSurface,
      onSurfaceVariant: StudentColors.onSurfaceVariant,
      outline: StudentColors.outline,
      outlineVariant: StudentColors.outlineVariant,
    ),
    dividerColor: StudentColors.outlineVariant.withValues(alpha: 0.4),
    splashFactory: InkRipple.splashFactory,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: StudentColors.primary,
        foregroundColor: StudentColors.onPrimary,
        elevation: 0,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: StudentColors.onSurfaceVariant,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        textStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    ),
  );
}

/// Khung giới hạn chiều rộng giống giao diện di động 390–448px trên desktop/web
/// và tràn đều trên điện thoại.
class StudentViewportFrame extends StatelessWidget {
  const StudentViewportFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: StudentColors.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: StudentSpacing.maxContentWidth,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Định dạng điểm theo chuẩn Việt Nam (ví dụ: 7,50).
String formatVietnameseScore(double score) {
  return score.toStringAsFixed(2).replaceAll('.', ',');
}

/// Định dạng thời gian mm:ss (bật tabular figures khi hiển thị).
String formatCountdown(int totalSeconds) {
  final clamped = totalSeconds < 0 ? 0 : totalSeconds;
  final minutes = clamped ~/ 60;
  final seconds = clamped % 60;
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

/// Định dạng thời gian làm bài bằng tiếng Việt.
String formatElapsedVietnamese(int totalSeconds) {
  final clamped = totalSeconds < 0 ? 0 : totalSeconds;
  final minutes = clamped ~/ 60;
  final seconds = clamped % 60;
  return '$minutes phút $seconds giây';
}
