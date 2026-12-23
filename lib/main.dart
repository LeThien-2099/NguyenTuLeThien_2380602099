import 'dart:ui' show FontFeature, PathMetric;

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const EduExamApp());

/// Ứng dụng EduExam theo hệ thống thiết kế "Academic Editorial" (Editorial Sharp).
class EduExamApp extends StatelessWidget {
  const EduExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: Colors.white,
        secondary: AppColors.secondary,
        onSecondary: Colors.white,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        tertiary: AppColors.tertiary,
        onTertiary: Colors.white,
        tertiaryContainer: AppColors.tertiaryContainer,
        onTertiaryContainer: AppColors.onTertiaryContainer,
        error: AppColors.error,
        onError: Colors.white,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.onErrorContainer,
        surface: AppColors.surfaceLowest,
        onSurface: AppColors.text,
        onSurfaceVariant: AppColors.textVariant,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
      ),
      dividerColor: AppColors.outlineVariant,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.text,
          backgroundColor: AppColors.surfaceLowest,
          side: const BorderSide(color: AppColors.outlineVariant),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        isDense: true,
        filled: true,
        fillColor: AppColors.surfaceLowest,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          borderSide: BorderSide(color: AppColors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          borderSide: BorderSide(color: AppColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          borderSide: BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          borderSide: BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          borderSide: BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.surfaceLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
    );

    return MaterialApp(
      title: 'EduExam',
      debugShowCheckedModeBanner: false,
      theme: baseTheme,
      home: const LoginPage(),
    );
  }
}

class AppColors {
  static const primary = Color(0xFF0037B0);
  static const primaryContainer = Color(0xFF1D4ED8);
  static const secondary = Color(0xFF006C4A);
  static const secondaryContainer = Color(0xFF82F5C1);
  static const onSecondaryContainer = Color(0xFF002114);
  static const tertiary = Color(0xFF7F2500);
  static const tertiaryContainer = Color(0xFFFFDBCF);
  static const onTertiaryContainer = Color(0xFF390C00);
  static const error = Color(0xFFBA1A1A);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF410002);

  static const background = Color(0xFFF9F9F9);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const surfaceLow = Color(0xFFF3F3F4);
  static const surfaceContainer = Color(0xFFEEEEEE);
  static const surfaceHighest = Color(0xFFE2E2E2);
  static const surfaceVariant = Color(0xFFE0E1F4);
  static const outline = Color(0xFF747686);
  static const outlineVariant = Color(0xFFC4C5D7);

  static const text = Color(0xFF1A1C1C);
  static const textVariant = Color(0xFF434655);
}

const _tabularFigures = [FontFeature.tabularFigures()];

// ---------------------------------------------------------------------------
// Shared components
// ---------------------------------------------------------------------------

class BrandHeader extends StatelessWidget {
  const BrandHeader({
    super.key,
    this.compact = false,
    this.subtitle = 'Hệ thống khảo thí trực tuyến',
  });

  final bool compact;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 32.0 : 36.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.school,
            color: Colors.white,
            size: compact ? 18 : 20,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'EduExam',
                style: TextStyle(
                  fontSize: compact ? 16 : 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                  height: 1.2,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textVariant,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    this.icon,
  });

  const StatusBadge.error({
    super.key,
    required this.label,
    this.icon = Icons.error_outline,
  }) : backgroundColor = AppColors.errorContainer,
       foregroundColor = AppColors.onErrorContainer;

  const StatusBadge.success({
    super.key,
    required this.label,
    this.icon = Icons.check_circle_outline,
  }) : backgroundColor = AppColors.secondaryContainer,
       foregroundColor = AppColors.onSecondaryContainer;

  const StatusBadge.warning({
    super.key,
    required this.label,
    this.icon = Icons.spellcheck,
  }) : backgroundColor = AppColors.tertiaryContainer,
       foregroundColor = AppColors.onTertiaryContainer;

  const StatusBadge.neutral({
    super.key,
    required this.label,
    this.icon,
  }) : backgroundColor = AppColors.surfaceContainer,
       foregroundColor = AppColors.textVariant;

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foregroundColor),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: foregroundColor,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.text,
      ),
    );
  }
}

class _DashedBorderBox extends StatelessWidget {
  const _DashedBorderBox({
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(
        color: AppColors.outline,
        radius: 4,
        dashWidth: 6,
        dashGap: 4,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(4),
        ),
        padding: padding,
        child: child,
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({
    required this.color,
    required this.radius,
    required this.dashWidth,
    required this.dashGap,
  });

  final Color color;
  final double radius;
  final double dashWidth;
  final double dashGap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final source = Path()..addRRect(rrect);
    final dashed = Path();

    for (final PathMetric metric in source.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        dashed.addPath(metric.extractPath(distance, next), Offset.zero);
        distance += dashWidth + dashGap;
      }
    }

    canvas.drawPath(dashed, paint);
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashGap != dashGap;
  }
}

// ---------------------------------------------------------------------------
// Screen 1: LoginPage (ng_nh_p_t_i_kho_n)
// ---------------------------------------------------------------------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'tuan.nm@hust.edu.vn');
  final _passwordController = TextEditingController(text: '123456789012');

  bool _obscurePassword = true;
  bool _remember = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LecturerShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 448),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const BrandHeader(subtitle: 'Cổng Giảng viên'),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLowest,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  padding: const EdgeInsets.all(32),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Đăng nhập Giảng viên',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                            letterSpacing: -0.25,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Sử dụng tài khoản giảng viên nhà trường để quản lý đề thi và xem thống kê kết quả.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textVariant,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 24),
                        const _FieldLabel('Email nhà trường'),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'ten@truong.edu.vn',
                          ),
                          validator: (value) {
                            final text = value?.trim() ?? '';
                            if (text.isEmpty || !text.contains('@')) {
                              return 'Vui lòng nhập email nhà trường hợp lệ.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const _FieldLabel('Mật khẩu'),
                            InkWell(
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Vui lòng liên hệ quản trị viên nhà trường để cấp lại mật khẩu.',
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                'Quên mật khẩu?',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            hintText: 'Nhập mật khẩu',
                            suffixIcon: IconButton(
                              tooltip: 'Hiện hoặc ẩn mật khẩu',
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: AppColors.textVariant,
                                size: 20,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if ((value ?? '').isEmpty) {
                              return 'Vui lòng nhập mật khẩu.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        InkWell(
                          onTap: () => setState(() => _remember = !_remember),
                          borderRadius: BorderRadius.circular(4),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Checkbox(
                                  value: _remember,
                                  activeColor: AppColors.primary,
                                  side: const BorderSide(
                                    color: AppColors.outlineVariant,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  onChanged: (value) => setState(
                                    () => _remember = value ?? false,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Ghi nhớ phiên đăng nhập trên thiết bị này',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.textVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        FilledButton(
                          onPressed: _submitLogin,
                          child: const Text('Đăng nhập vào hệ thống'),
                        ),
                        const SizedBox(height: 20),
                        const Divider(height: 1),
                        const SizedBox(height: 16),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 4,
                          children: [
                            const Text(
                              'Chưa có tài khoản?',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textVariant,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const RegisterPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                'Đăng ký tài khoản mới',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Screen 2: RegisterPage (ng_k_t_i_kho_n)
// ---------------------------------------------------------------------------

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _codeController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submitRegister() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LecturerShell()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 448),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const BrandHeader(subtitle: 'Cổng Giảng viên'),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLowest,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  padding: const EdgeInsets.all(32),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Đăng ký tài khoản Giảng viên',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                            letterSpacing: -0.25,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Tạo tài khoản giảng viên để import đề thi, rà soát nội dung và theo dõi kết quả thi.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textVariant,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 24),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final nameField = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const _FieldLabel('Họ và tên'),
                                const SizedBox(height: 6),
                                TextFormField(
                                  controller: _nameController,
                                  decoration: const InputDecoration(
                                    hintText: 'Nguyễn Minh Tuấn',
                                  ),
                                  validator: (value) {
                                    if ((value?.trim() ?? '').isEmpty) {
                                      return 'Nhập họ tên';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            );
                            final codeField = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const _FieldLabel('Mã giảng viên'),
                                const SizedBox(height: 6),
                                TextFormField(
                                  controller: _codeController,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 13,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'GV-2026-0412',
                                  ),
                                  validator: (value) {
                                    if ((value?.trim() ?? '').isEmpty) {
                                      return 'Nhập mã';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            );

                            if (constraints.maxWidth < 340) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  nameField,
                                  const SizedBox(height: 16),
                                  codeField,
                                ],
                              );
                            }

                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: nameField),
                                const SizedBox(width: 16),
                                Expanded(child: codeField),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        const _FieldLabel('Email nhà trường'),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'ten@hust.edu.vn',
                          ),
                          validator: (value) {
                            final text = value?.trim() ?? '';
                            if (text.isEmpty || !text.contains('@')) {
                              return 'Vui lòng nhập email hợp lệ.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        const _FieldLabel('Mật khẩu'),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            hintText: 'Tối thiểu 8 ký tự',
                            suffixIcon: IconButton(
                              tooltip: 'Hiện hoặc ẩn mật khẩu',
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: AppColors.textVariant,
                                size: 20,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if ((value ?? '').length < 8) {
                              return 'Mật khẩu phải có ít nhất 8 ký tự.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        const _FieldLabel('Xác nhận mật khẩu'),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _confirmController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            hintText: 'Nhập lại mật khẩu',
                          ),
                          validator: (value) {
                            if (value != _passwordController.text) {
                              return 'Mật khẩu xác nhận không khớp.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        FilledButton(
                          onPressed: _submitRegister,
                          child: const Text('Tạo tài khoản'),
                        ),
                        const SizedBox(height: 20),
                        const Divider(height: 1),
                        const SizedBox(height: 16),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 4,
                          children: [
                            const Text(
                              'Đã có tài khoản?',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textVariant,
                              ),
                            ),
                            InkWell(
                              onTap: () => Navigator.of(context).pop(),
                              child: const Text(
                                'Đăng nhập ngay',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// LecturerShell (Shared left sidebar + top bar)
// ---------------------------------------------------------------------------

class LecturerShell extends StatefulWidget {
  const LecturerShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<LecturerShell> createState() => _LecturerShellState();
}

class _LecturerShellState extends State<LecturerShell> {
  late int _selectedIndex = widget.initialIndex;
  bool _shuffleQuestions = true;
  bool _shuffleAnswers = true;

  static const _pageTitles = [
    'Import đề thi từ file Word',
    'Xem trước & Chỉnh sửa đề thi',
    'Thống kê & Phân tích kết quả sau khi thi',
  ];

  Widget _buildActivePage() {
    switch (_selectedIndex) {
      case 0:
        return ImportExamPage(
          shuffleQuestions: _shuffleQuestions,
          shuffleAnswers: _shuffleAnswers,
          onShuffleQuestionsChanged: (value) =>
              setState(() => _shuffleQuestions = value),
          onShuffleAnswersChanged: (value) =>
              setState(() => _shuffleAnswers = value),
          onSaveExam: () => setState(() => _selectedIndex = 1),
        );
      case 1:
        return ExamReviewPage(
          shuffleQuestions: _shuffleQuestions,
          shuffleAnswers: _shuffleAnswers,
          onImportExam: () => setState(() => _selectedIndex = 0),
          onViewStats: () => setState(() => _selectedIndex = 2),
        );
      default:
        return const ExamStatsPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 960;

    return Scaffold(
      appBar: wide
          ? null
          : AppBar(
              backgroundColor: AppColors.surfaceLowest,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              bottom: const PreferredSize(
                preferredSize: Size.fromHeight(1),
                child: Divider(height: 1),
              ),
              title: Text(
                _pageTitles[_selectedIndex],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              actions: [
                if (MediaQuery.sizeOf(context).width >= 560)
                  const Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: Center(child: _SemesterBadge()),
                  ),
              ],
            ),
      drawer: wide
          ? null
          : Drawer(
              backgroundColor: AppColors.surfaceLow,
              shape: const RoundedRectangleBorder(),
              child: SafeArea(child: _buildSidebar(isDrawer: true)),
            ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (wide)
            SizedBox(
              width: 220,
              child: _buildSidebar(isDrawer: false),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (wide)
                  Container(
                    height: 64,
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceLowest,
                      border: Border(
                        bottom: BorderSide(color: AppColors.outlineVariant),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _pageTitles[_selectedIndex],
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text,
                              letterSpacing: -0.25,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const _SemesterBadge(),
                      ],
                    ),
                  ),
                Expanded(child: _buildActivePage()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar({required bool isDrawer}) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceLow,
        border: Border(
          right: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: BrandHeader(
              compact: true,
              subtitle: 'Cổng Giảng viên',
            ),
          ),
          _navItem(Icons.upload_file, 'Import đề thi', 0, isDrawer),
          _navItem(Icons.rate_review, 'Đề thi & Xuất bản', 1, isDrawer),
          _navItem(Icons.analytics, 'Thống kê kết quả', 2, isDrawer),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.outlineVariant),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TS. Nguyễn Minh Tuấn',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Khoa CNTT · ĐH Bách Khoa',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textVariant,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (_) => false,
                  ),
                  icon: const Icon(Icons.logout, size: 14),
                  label: const Text('Đăng xuất'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index, bool isDrawer) {
    final selected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      child: Material(
        color: selected ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
        child: InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: () {
            setState(() => _selectedIndex = index);
            if (isDrawer) Navigator.of(context).pop();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: selected ? Colors.white : AppColors.textVariant,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: selected ? Colors.white : AppColors.textVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SemesterBadge extends StatelessWidget {
  const _SemesterBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: const Text(
        'Học kỳ I · 2026–2027',
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 12,
          color: AppColors.textVariant,
          fontFeatures: _tabularFigures,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Screen 3: ImportExamPage (gi_ng_vi_n_import_thi)
// ---------------------------------------------------------------------------

class ImportExamPage extends StatefulWidget {
  const ImportExamPage({
    super.key,
    required this.shuffleQuestions,
    required this.shuffleAnswers,
    required this.onShuffleQuestionsChanged,
    required this.onShuffleAnswersChanged,
    required this.onSaveExam,
  });

  final bool shuffleQuestions;
  final bool shuffleAnswers;
  final ValueChanged<bool> onShuffleQuestionsChanged;
  final ValueChanged<bool> onShuffleAnswersChanged;
  final VoidCallback onSaveExam;

  @override
  State<ImportExamPage> createState() => _ImportExamPageState();
}

class _ImportExamPageState extends State<ImportExamPage> {
  bool _hasError = true;
  String? _customFileName;
  String? _customFileMeta;

  String get _displayFileName {
    if (_customFileName != null) return _customFileName!;
    return _hasError
        ? 'De_Thi_Giua_Ky_CSDL_2026_v1.docx'
        : 'Reading_v10.docx';
  }

  String get _displayFileMeta {
    if (_customFileMeta != null) return _customFileMeta!;
    return 'Dung lượng: 148 KB · Định dạng: Microsoft Word (.docx) · Kiểm tra lúc 14:22';
  }

  void _setMode({required bool hasError}) {
    setState(() {
      _hasError = hasError;
      _customFileName = null;
      _customFileMeta = null;
    });
  }

  Future<void> _pickDocxFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['docx'],
      withData: true,
    );

    if (result == null || result.files.isEmpty) return;

    final file = result.files.single;
    final sizeInKb = file.size / 1024;
    final sizeLabel = sizeInKb < 1024
        ? '${sizeInKb.toStringAsFixed(0)} KB'
        : '${(sizeInKb / 1024).toStringAsFixed(1)} MB';

    setState(() {
      _customFileName = file.name;
      _customFileMeta =
          'Dung lượng: $sizeLabel · Định dạng: Microsoft Word (.docx) · Đã chọn từ máy';
      _hasError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Section 1: Upload .docx
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '1. Tải lên tài liệu đề thi (.docx)',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: 4),
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textVariant,
                              height: 1.45,
                            ),
                            children: [
                              TextSpan(text: 'Hệ thống tự động kiểm tra tag '),
                              TextSpan(
                                text: '[Q]',
                                style: TextStyle(fontFamily: 'monospace'),
                              ),
                              TextSpan(text: ', '),
                              TextSpan(
                                text: '[ANS]',
                                style: TextStyle(fontFamily: 'monospace'),
                              ),
                              TextSpan(
                                text:
                                    ', thứ tự câu và nội dung trùng lặp trước khi lưu vào CSDL.',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  _ImportModeSwitcher(
                    hasError: _hasError,
                    onChanged: (errorMode) => _setMode(hasError: errorMode),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _DashedBorderBox(
                padding: const EdgeInsets.all(24),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final fileInfo = Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLow,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: AppColors.outlineVariant),
                          ),
                          child: const Icon(
                            Icons.description_outlined,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    _displayFileName,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.text,
                                    ),
                                  ),
                                  if (_hasError)
                                    const StatusBadge.error(
                                      label: '4 lỗi định dạng',
                                    )
                                  else
                                    const StatusBadge.success(
                                      label: 'Hợp lệ · 100 câu',
                                      icon: Icons.check_circle,
                                    ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _displayFileMeta,
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 12,
                                  color: AppColors.textVariant,
                                  fontFeatures: _tabularFigures,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

                    final pickButton = FilledButton.icon(
                      onPressed: _pickDocxFile,
                      icon: const Icon(Icons.upload_file, size: 18),
                      label: const Text('Import đề thi (.docx)'),
                    );

                    if (constraints.maxWidth < 640) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          fileInfo,
                          const SizedBox(height: 16),
                          pickButton,
                        ],
                      );
                    }

                    return Row(
                      children: [
                        Expanded(child: fileInfo),
                        const SizedBox(width: 16),
                        pickButton,
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Section 2A / 2B: Validation Result
              if (_hasError) _buildErrorPanel() else _buildValidPanel(),
              const SizedBox(height: 40),

              // Section 3: Shuffle Config & Save to DB
              const Text(
                '2. Cấu hình hoán vị & Lưu vào CSDL',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLowest,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final qToggle = _ShuffleToggleTile(
                          title: 'Hoán vị câu hỏi',
                          description:
                              'Xáo trộn thứ tự các câu hỏi cho từng sinh viên khi bắt đầu thi.',
                          value: widget.shuffleQuestions,
                          onChanged: widget.onShuffleQuestionsChanged,
                        );
                        final aToggle = _ShuffleToggleTile(
                          title: 'Hoán vị câu trả lời',
                          description:
                              'Đảo thứ tự các phương án A, B, C, D và tự động ánh xạ lại đáp án đúng.',
                          value: widget.shuffleAnswers,
                          onChanged: widget.onShuffleAnswersChanged,
                        );

                        if (constraints.maxWidth < 640) {
                          return Column(
                            children: [
                              qToggle,
                              const SizedBox(height: 16),
                              aToggle,
                            ],
                          );
                        }

                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: qToggle),
                              const SizedBox(width: 16),
                              Expanded(child: aToggle),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    const Divider(height: 1),
                    const SizedBox(height: 16),
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 16,
                      runSpacing: 12,
                      children: [
                        Text(
                          _hasError
                              ? 'Nút lưu chỉ khả dụng khi file .docx không còn lỗi định dạng.'
                              : 'File đạt chuẩn. Nhấn Lưu đề thi để chuyển sang bước rà soát và xuất bản.',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textVariant,
                          ),
                        ),
                        FilledButton.icon(
                          onPressed: _hasError ? null : widget.onSaveExam,
                          style: FilledButton.styleFrom(
                            disabledBackgroundColor: AppColors.surfaceContainer,
                            disabledForegroundColor: AppColors.textVariant
                                .withValues(alpha: 0.7),
                          ),
                          icon: const Icon(Icons.save_outlined, size: 18),
                          label: const Text('Lưu đề thi vào CSDL'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorPanel() {
    const errors = [
      (
        'Câu 08',
        'Thiếu tag [ANS]',
        'Không tìm thấy dòng khai báo đáp án đúng [ANS: A/B/C/D] ở cuối câu hỏi.',
      ),
      (
        'Câu 14',
        'Thiếu đáp án',
        'Câu hỏi chỉ có 3 phương án (A, B, C), bị thiếu phương án D theo chuẩn 4 lựa chọn.',
      ),
      (
        'Câu 19 → 21',
        'Sai số thứ tự câu',
        'Đánh số nhảy cóc từ Câu 19 sang Câu 21, bị thiếu Câu 20 trong chuỗi liên tục.',
      ),
      (
        'Câu 27',
        'Nội dung trùng lặp',
        'Nội dung câu hỏi trùng khớp 100% với Câu 05 ("Chuẩn hóa BCNF giải quyết bất thường nào?").',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.errorContainer,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: AppColors.error),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.gpp_bad, color: AppColors.onErrorContainer, size: 22),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Đã hủy toàn bộ quá trình import — Không lưu dữ liệu vào CSDL',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onErrorContainer,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Hệ thống phát hiện 4 lỗi cấu trúc trong file Word. Vui lòng mở file gốc, sửa đúng các vị trí bên dưới và tải lên lại.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.onErrorContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceLowest,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 720, maxWidth: 960),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceLow,
                      border: Border(
                        bottom: BorderSide(color: AppColors.outlineVariant),
                      ),
                    ),
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 120,
                          child: Text(
                            'Vị trí câu',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textVariant,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 170,
                          child: Text(
                            'Loại lỗi phát hiện',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textVariant,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Mô tả chi tiết để giảng viên sửa',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  for (int i = 0; i < errors.length; i++)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: i == errors.length - 1
                            ? null
                            : const Border(
                                bottom: BorderSide(
                                  color: AppColors.outlineVariant,
                                ),
                              ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 120,
                            child: Text(
                              errors[i].$1,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 12,
                                color: AppColors.text,
                                fontFeatures: _tabularFigures,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 170,
                            child: Text(
                              errors[i].$2,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.error,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              errors[i].$3,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.text,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildValidPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondaryContainer,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.secondary),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified,
            color: AppColors.onSecondaryContainer,
            size: 22,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kiểm tra định dạng hợp lệ — 100/100 câu hỏi đạt chuẩn (Reading v10.docx)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Đầy đủ câu hỏi Part 5, 6, 7 (Câu 101–200) và đáp án đúng [ANS], không phát hiện câu hỏi trùng lặp. Sẵn sàng cấu hình hoán vị và đẩy vào bài thi.',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ImportModeSwitcher extends StatelessWidget {
  const _ImportModeSwitcher({
    required this.hasError,
    required this.onChanged,
  });

  final bool hasError;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ModeChip(
            label: 'Mẫu file lỗi (Đã hủy)',
            active: hasError,
            onTap: () => onChanged(true),
          ),
          const SizedBox(width: 4),
          _ModeChip(
            label: 'Mẫu file hợp lệ',
            active: !hasError,
            onTap: () => onChanged(false),
          ),
        ],
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? AppColors.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: active ? Colors.white : AppColors.textVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _ShuffleToggleTile extends StatelessWidget {
  const _ShuffleToggleTile({
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceLow,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Switch(
              value: value,
              onChanged: onChanged,
              activeTrackColor: AppColors.primary,
              activeThumbColor: Colors.white,
              inactiveTrackColor: AppColors.surfaceHighest,
              inactiveThumbColor: AppColors.textVariant,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Screen 4: ExamReviewPage (gi_ng_vi_n_ch_nh_s_a_n_i_dung_thi_sau_khi_import)
// ---------------------------------------------------------------------------

enum _ReviewFilter { all, part5, part6, part7, spelling }

enum _InteractionMode { answerKey, testQuiz }

enum _ExamPart { part5, part6, part7 }

class _QuestionItem {
  _QuestionItem({
    required this.number,
    required this.part,
    required this.text,
    required this.options,
    required this.correctIndex,
    this.typoWord,
    this.suggestedFix,
    this.fixedCleanText,
  });

  final String number;
  final _ExamPart part;
  String text;
  final List<String> options;
  int correctIndex;
  int? selectedTestIndex;
  String? typoWord;
  String? suggestedFix;
  final String? fixedCleanText;
  bool fixedByQuickAction = false;
  bool isEditing = false;

  bool get hasTypo => typoWord != null && typoWord!.isNotEmpty;
}

class ExamReviewPage extends StatefulWidget {
  const ExamReviewPage({
    super.key,
    this.shuffleQuestions = true,
    this.shuffleAnswers = true,
    this.onImportExam,
    this.onViewStats,
  });

  final bool shuffleQuestions;
  final bool shuffleAnswers;
  final VoidCallback? onImportExam;
  final VoidCallback? onViewStats;

  @override
  State<ExamReviewPage> createState() => _ExamReviewPageState();
}

class _ExamReviewPageState extends State<ExamReviewPage> {
  static const _optionLetters = ['A', 'B', 'C', 'D'];

  bool _published = false;
  _ReviewFilter _filter = _ReviewFilter.all;
  _InteractionMode _interactionMode = _InteractionMode.answerKey;
  late final List<_QuestionItem> _questions;
  late final List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _questions = [
      _QuestionItem(
        number: 'Câu 101',
        part: _ExamPart.part5,
        text:
            'Please contact the product distributor, not the retail store, if ------- need replacement parts.',
        options: const ['your', 'you', 'yourself', 'yours'],
        correctIndex: 1,
      ),
      _QuestionItem(
        number: 'Câu 102',
        part: _ExamPart.part5,
        text:
            "AGU Group's insurance rates have remained steady ------- the last three years.",
        options: const ['at', 'by', 'likewise', 'for'],
        correctIndex: 3,
      ),
      _QuestionItem(
        number: 'Câu 103',
        part: _ExamPart.part5,
        text:
            "Sage Bistro's menu features avariety ------- of seafood items than Almaner Pavilion's.",
        options: const ['wide', 'widest', 'wider', 'widely'],
        correctIndex: 2,
        typoWord: 'avariety',
        suggestedFix: 'a variety',
        fixedCleanText:
            "Sage Bistro's menu features a ------- variety of seafood items than Almaner Pavilion's.",
      ),
      _QuestionItem(
        number: 'Câu 107',
        part: _ExamPart.part5,
        text:
            'The Cullingford Bridge took ------- ashort amount of time to be repaired.',
        options: const ['surprise', 'surprisingly', 'surprising', 'surprised'],
        correctIndex: 1,
        typoWord: 'ashort',
        suggestedFix: 'a short',
        fixedCleanText:
            'The Cullingford Bridge took a ------- short amount of time to be repaired.',
      ),
      _QuestionItem(
        number: 'Câu 131',
        part: _ExamPart.part6,
        text:
            'Chọn từ phù hợp cho vị trí [131]: "it is time for the IT department to ------- mandatory server maintenance and updates."',
        options: const ['suggest', 'perform', 'cancel', 'revise'],
        correctIndex: 1,
      ),
      _QuestionItem(
        number: 'Câu 147',
        part: _ExamPart.part7,
        text: 'What type of business most likely provided the receipt?',
        options: const [
          'A caterer',
          'A vegetable market',
          'A café',
          'An online retailer',
        ],
        correctIndex: 2,
      ),
      _QuestionItem(
        number: 'Câu 148',
        part: _ExamPart.part7,
        text: 'How much money can survey participants save?',
        options: const [r'$2.25', r'$2.75', r'$4.00', r'$9.00'],
        correctIndex: 0,
      ),
    ];
    _controllers = _questions
        .map((q) => TextEditingController(text: q.text))
        .toList();
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  int get _spellingCount => _questions.where((q) => q.hasTypo).length;

  String get _shuffleSummary {
    if (widget.shuffleQuestions && widget.shuffleAnswers) {
      return 'Hoán vị câu hỏi & đáp án: Đang bật';
    }
    if (widget.shuffleQuestions) {
      return 'Hoán vị câu hỏi: Đang bật';
    }
    if (widget.shuffleAnswers) {
      return 'Hoán vị đáp án: Đang bật';
    }
    return 'Hoán vị câu hỏi & đáp án: Đang tắt';
  }

  void _setInteractionMode(_InteractionMode mode) {
    setState(() {
      _interactionMode = mode;
      for (final item in _questions) {
        item.selectedTestIndex = null;
      }
    });
  }

  void _handleOptionTap(int questionIndex, int optionIndex) {
    final item = _questions[questionIndex];
    setState(() {
      if (_interactionMode == _InteractionMode.answerKey) {
        item.correctIndex = optionIndex;
      } else {
        item.selectedTestIndex = optionIndex;
      }
    });
  }

  void _applyQuickFix(int index) {
    final item = _questions[index];
    if (item.typoWord == null || item.suggestedFix == null) return;
    setState(() {
      item.text =
          item.fixedCleanText ??
          item.text.replaceFirst(item.typoWord!, item.suggestedFix!);
      _controllers[index].text = item.text;
      item.typoWord = null;
      item.suggestedFix = null;
      item.fixedByQuickAction = true;
    });
  }

  void _saveEdit(int index) {
    final item = _questions[index];
    final nextText = _controllers[index].text.trim();
    if (nextText.isEmpty) return;
    setState(() {
      item.text = nextText;
      if (item.typoWord != null && !nextText.contains(item.typoWord!)) {
        item.typoWord = null;
        item.suggestedFix = null;
        item.fixedByQuickAction = true;
      }
      item.isEditing = false;
    });
  }

  bool _showPart(_ExamPart part) {
    return switch (_filter) {
      _ReviewFilter.all => true,
      _ReviewFilter.part5 => part == _ExamPart.part5,
      _ReviewFilter.part6 => part == _ExamPart.part6,
      _ReviewFilter.part7 => part == _ExamPart.part7,
      _ReviewFilter.spelling => false,
    };
  }

  List<({int index, _QuestionItem item})> _entriesForPart(_ExamPart part) {
    return [
      for (int i = 0; i < _questions.length; i++)
        if (_questions[i].part == part) (index: i, item: _questions[i]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeaderCard(),
              const SizedBox(height: 32),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 896),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _buildQuestionSections(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    final isKeyMode = _interactionMode == _InteractionMode.answerKey;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.start,
            spacing: 16,
            runSpacing: 16,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLow,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: AppColors.outlineVariant),
                          ),
                          child: const Text(
                            'TOEIC-READ-V10',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                        if (_published)
                          const StatusBadge.success(
                            label: 'Đã xuất bản · Đang mở thi',
                            icon: Icons.check_circle,
                          )
                        else
                          const StatusBadge.warning(
                            label: 'Bản nháp · Chưa xuất bản',
                            icon: Icons.edit_document,
                          ),
                        const StatusBadge.success(
                          label: 'Đã nhập từ Reading v10.docx',
                          icon: Icons.task_alt,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Đề thi Đọc hiểu — Reading v10 (ETS Test)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '100 câu hỏi trắc nghiệm (Part 5, 6, 7 · Câu 101–200) · Thời gian làm bài: 75 phút · $_shuffleSummary',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textVariant,
                        fontFeatures: _tabularFigures,
                      ),
                    ),
                  ],
                ),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: widget.onImportExam,
                    icon: const Icon(
                      Icons.upload_file,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    label: const Text('Import đề thi'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () =>
                        setState(() => _filter = _ReviewFilter.spelling),
                    icon: const Icon(
                      Icons.spellcheck,
                      size: 18,
                      color: AppColors.tertiary,
                    ),
                    label: Text('Rà soát lỗi chính tả ($_spellingCount)'),
                  ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: _published
                          ? AppColors.secondary
                          : AppColors.primary,
                    ),
                    onPressed: () => setState(() => _published = !_published),
                    icon: Icon(
                      _published ? Icons.lock_open : Icons.publish,
                      size: 18,
                    ),
                    label: Text(
                      _published
                          ? 'Đang cho phép thi'
                          : 'Xuất bản & Cho phép thi',
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceLow,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isKeyMode
                            ? 'Chế độ hiện tại: Thiết lập đáp án đúng (Giảng viên)'
                            : 'Chế độ hiện tại: Thử nghiệm chấm Đúng/Sai',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isKeyMode
                            ? 'Nhấn vào phương án A, B, C hoặc D trên từng câu hỏi để chọn/đổi đáp án đúng lưu vào hệ thống.'
                            : 'Nhấn thử một đáp án A, B, C hoặc D để kiểm tra phản hồi Đúng/Sai như khi sinh viên làm bài.',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLowest,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ModeChip(
                        label: 'Chọn đáp án đúng',
                        active: isKeyMode,
                        onTap: () =>
                            _setInteractionMode(_InteractionMode.answerKey),
                      ),
                      const SizedBox(width: 4),
                      _ModeChip(
                        label: 'Thử nghiệm Đúng/Sai',
                        active: !isKeyMode,
                        onTap: () =>
                            _setInteractionMode(_InteractionMode.testQuiz),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 8,
            children: [
              Text(
                _published
                    ? 'Đề thi Reading v10 đã được xuất bản. Sinh viên có thể làm bài và hệ thống tự động chấm đúng/sai theo đáp án đã chọn.'
                    : 'Sinh viên chỉ có thể thấy và bắt đầu làm bài sau khi giảng viên nhấn Xuất bản đề thi.',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textVariant,
                ),
              ),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: [
                  _FilterPill(
                    label: 'Tất cả (100)',
                    active: _filter == _ReviewFilter.all,
                    onTap: () => setState(() => _filter = _ReviewFilter.all),
                  ),
                  _FilterPill(
                    label: 'Part 5',
                    active: _filter == _ReviewFilter.part5,
                    onTap: () => setState(() => _filter = _ReviewFilter.part5),
                  ),
                  _FilterPill(
                    label: 'Part 6',
                    active: _filter == _ReviewFilter.part6,
                    onTap: () => setState(() => _filter = _ReviewFilter.part6),
                  ),
                  _FilterPill(
                    label: 'Part 7',
                    active: _filter == _ReviewFilter.part7,
                    onTap: () => setState(() => _filter = _ReviewFilter.part7),
                  ),
                  _FilterPill(
                    label: 'Nghi ngờ chính tả ($_spellingCount)',
                    active: _filter == _ReviewFilter.spelling,
                    onTap: () =>
                        setState(() => _filter = _ReviewFilter.spelling),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildQuestionSections() {
    if (_filter == _ReviewFilter.spelling) {
      final spellingEntries = [
        for (int i = 0; i < _questions.length; i++)
          if (_questions[i].hasTypo) (index: i, item: _questions[i]),
      ];

      if (spellingEntries.isEmpty) {
        return [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceLowest,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: const Text(
              'Không còn câu hỏi nào nghi ngờ lỗi chính tả.',
              style: TextStyle(fontSize: 14, color: AppColors.textVariant),
            ),
          ),
        ];
      }

      return [
        for (int k = 0; k < spellingEntries.length; k++) ...[
          _buildQuestionCard(
            spellingEntries[k].index,
            spellingEntries[k].item,
          ),
          if (k < spellingEntries.length - 1) const SizedBox(height: 24),
        ],
      ];
    }

    final children = <Widget>[];

    if (_showPart(_ExamPart.part5)) {
      children.add(
        const _PartSectionHeader(
          tag: 'PART 5',
          title: 'Incomplete Sentences (Câu 101–130)',
          hint: 'Nhấn vào đáp án để chọn/đổi đáp án đúng',
        ),
      );
      children.add(const SizedBox(height: 16));
      final entries = _entriesForPart(_ExamPart.part5);
      for (int k = 0; k < entries.length; k++) {
        children.add(_buildQuestionCard(entries[k].index, entries[k].item));
        if (k < entries.length - 1) children.add(const SizedBox(height: 24));
      }
    }

    if (_showPart(_ExamPart.part6)) {
      if (children.isNotEmpty) children.add(const SizedBox(height: 32));
      children.add(
        const _PartSectionHeader(
          tag: 'PART 6',
          title: 'Text Completion (Câu 131–146)',
        ),
      );
      children.add(const SizedBox(height: 16));
      children.add(
        const _PassageCard(
          label: 'Đoạn văn · Câu 131–134 (Memo)',
          meta: 'To: All Employees · Subject: Server Maintenance Reminder',
          spans: [
            TextSpan(
              text: 'Please be advised it is time for the IT department to ',
            ),
            TextSpan(
              text: '[131]',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            TextSpan(text: ' mandatory server maintenance and updates. '),
            TextSpan(
              text: '[132]',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            TextSpan(
              text:
                  ' There will be no Internet service in the building from 7:00 P.M. Wednesday, March 12, until 9:00 A.M. Thursday, March 13. In addition, please note there will be no remote access available. During this regularly scheduled maintenance, you will not have access to your e-mail, calendar, or contacts.',
            ),
          ],
        ),
      );
      children.add(const SizedBox(height: 24));
      final entries = _entriesForPart(_ExamPart.part6);
      for (int k = 0; k < entries.length; k++) {
        children.add(_buildQuestionCard(entries[k].index, entries[k].item));
        if (k < entries.length - 1) children.add(const SizedBox(height: 24));
      }
    }

    if (_showPart(_ExamPart.part7)) {
      if (children.isNotEmpty) children.add(const SizedBox(height: 32));
      children.add(
        const _PartSectionHeader(
          tag: 'PART 7',
          title: 'Reading Comprehension (Câu 147–200)',
        ),
      );
      children.add(const SizedBox(height: 16));
      children.add(
        const _PassageCard(
          label: 'Đoạn văn · Câu 147–148 (Receipt)',
          meta: "Siobhan's · Toronto, Ontario",
          spans: [
            TextSpan(
              text:
                  r'Order #55234 (Dine-in): 1 Medium Coffee $2.25 · 1 Large Coffee $2.75 · 2 Croissants $4.00 · Subtotal $9.00 · Total $10.17. Tell us how we did today and get a free medium coffee! Fill out our online survey at www.siobhans.ca/survey to receive a code for a free medium coffee when you buy any regular-priced pastry.',
            ),
          ],
        ),
      );
      children.add(const SizedBox(height: 24));
      final entries = _entriesForPart(_ExamPart.part7);
      for (int k = 0; k < entries.length; k++) {
        children.add(_buildQuestionCard(entries[k].index, entries[k].item));
        if (k < entries.length - 1) children.add(const SizedBox(height: 24));
      }
    }

    children.add(const SizedBox(height: 24));
    children.add(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceLow,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            const Text(
              'Đã nạp đầy đủ 100/100 câu hỏi (Câu 101–200) từ Reading v10.docx và gắn sẵn đáp án đúng.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textVariant,
                fontFeatures: _tabularFigures,
              ),
            ),
            InkWell(
              onTap: widget.onViewStats,
              borderRadius: BorderRadius.circular(4),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  'Xem thống kê kết quả thi →',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return children;
  }

  Widget _buildQuestionCard(int index, _QuestionItem item) {
    final correctLetter = _optionLetters[item.correctIndex];
    final isTestMode = _interactionMode == _InteractionMode.testQuiz;
    final chosenIndex = item.selectedTestIndex;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    item.number,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                      fontFeatures: _tabularFigures,
                    ),
                  ),
                  if (item.hasTypo)
                    const StatusBadge.warning(label: '1 lỗi chính tả')
                  else if (item.fixedByQuickAction)
                    const StatusBadge.success(
                      label: 'Đã sửa chính tả',
                      icon: Icons.check_circle,
                    ),
                  StatusBadge.success(
                    label: 'Đáp án đúng: $correctLetter',
                    icon: Icons.check_circle,
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (item.hasTypo && item.suggestedFix != null)
                    Material(
                      color: AppColors.tertiaryContainer,
                      borderRadius: BorderRadius.circular(4),
                      child: InkWell(
                        onTap: () => _applyQuickFix(index),
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.auto_fix_high,
                                size: 14,
                                color: AppColors.onTertiaryContainer,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Sửa "${item.typoWord}" → "${item.suggestedFix}"',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.onTertiaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onPressed: () => setState(() {
                      item.isEditing = !item.isEditing;
                      if (item.isEditing) {
                        _controllers[index].text = item.text;
                      }
                    }),
                    icon: Icon(
                      Icons.edit_outlined,
                      size: 14,
                      color: item.isEditing
                          ? AppColors.primary
                          : AppColors.text,
                    ),
                    label: const Text('Chỉnh sửa nội dung'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildHighlightedQuestionText(item),
          if (item.isEditing) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceLow,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _FieldLabel('Chỉnh sửa nội dung ${item.number}'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _controllers[index],
                    maxLines: 3,
                    minLines: 2,
                    style: const TextStyle(fontSize: 14, color: AppColors.text),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => setState(() => item.isEditing = false),
                        child: const Text('Hủy'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () => _saveEdit(index),
                        child: const Text('Lưu câu hỏi'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final twoCols = constraints.maxWidth >= 560;
              Widget tileFor(int optIndex) {
                final _AnswerVisualState state;
                if (!isTestMode) {
                  state = optIndex == item.correctIndex
                      ? _AnswerVisualState.correct
                      : _AnswerVisualState.idle;
                } else if (chosenIndex == null) {
                  state = _AnswerVisualState.idle;
                } else if (optIndex == item.correctIndex) {
                  state = _AnswerVisualState.correct;
                } else if (optIndex == chosenIndex) {
                  state = _AnswerVisualState.wrong;
                } else {
                  state = _AnswerVisualState.idle;
                }

                return _AnswerTile(
                  letter: _optionLetters[optIndex],
                  text: item.options[optIndex],
                  state: state,
                  onTap: () => _handleOptionTap(index, optIndex),
                );
              }

              if (!twoCols) {
                return Column(
                  children: [
                    for (int i = 0; i < item.options.length; i++) ...[
                      tileFor(i),
                      if (i < item.options.length - 1)
                        const SizedBox(height: 8),
                    ],
                  ],
                );
              }
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: tileFor(0)),
                      const SizedBox(width: 8),
                      Expanded(child: tileFor(1)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(child: tileFor(2)),
                      const SizedBox(width: 8),
                      Expanded(child: tileFor(3)),
                    ],
                  ),
                ],
              );
            },
          ),
          if (isTestMode && chosenIndex != null) ...[
            const SizedBox(height: 12),
            Text(
              chosenIndex == item.correctIndex
                  ? 'Chính xác! Đáp án ${_optionLetters[chosenIndex]} là đáp án đúng.'
                  : 'Chưa đúng. Bạn đã chọn ${_optionLetters[chosenIndex]} — Đáp án đúng là $correctLetter.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: chosenIndex == item.correctIndex
                    ? AppColors.secondary
                    : AppColors.error,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHighlightedQuestionText(_QuestionItem item) {
    final typo = item.typoWord;
    if (typo == null || !item.text.contains(typo)) {
      return Text(
        item.text,
        style: const TextStyle(
          fontSize: 16,
          color: AppColors.text,
          height: 1.5,
        ),
      );
    }

    final start = item.text.indexOf(typo);
    final before = item.text.substring(0, start);
    final after = item.text.substring(start + typo.length);

    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 16,
          color: AppColors.text,
          height: 1.5,
        ),
        children: [
          TextSpan(text: before),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: AppColors.tertiaryContainer,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                typo,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.onTertiaryContainer,
                  height: 1.3,
                ),
              ),
            ),
          ),
          TextSpan(text: after),
        ],
      ),
    );
  }
}

class _PartSectionHeader extends StatelessWidget {
  const _PartSectionHeader({
    required this.tag,
    required this.title,
    this.hint,
  });

  final String tag;
  final String title;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 6,
      children: [
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceLow,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Text(
                tag,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: AppColors.text,
                ),
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
              ),
            ),
          ],
        ),
        if (hint != null)
          Text(
            hint!,
            style: const TextStyle(fontSize: 14, color: AppColors.textVariant),
          ),
      ],
    );
  }
}

class _PassageCard extends StatelessWidget {
  const _PassageCard({
    required this.label,
    required this.meta,
    required this.spans,
  });

  final String label;
  final String meta;
  final List<InlineSpan> spans;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 4,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: AppColors.primary,
                ),
              ),
              Text(
                meta,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.text,
                height: 1.6,
              ),
              children: spans,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? AppColors.surfaceVariant : Colors.transparent,
      borderRadius: BorderRadius.circular(4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: active ? AppColors.text : AppColors.textVariant,
              fontFeatures: _tabularFigures,
            ),
          ),
        ),
      ),
    );
  }
}

enum _AnswerVisualState { idle, correct, wrong }

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.letter,
    required this.text,
    required this.state,
    required this.onTap,
  });

  final String letter;
  final String text;
  final _AnswerVisualState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color border;
    final Color letterColor;
    final Color fg;
    final IconData? icon;

    switch (state) {
      case _AnswerVisualState.correct:
        bg = AppColors.secondaryContainer;
        border = AppColors.secondary;
        letterColor = AppColors.onSecondaryContainer;
        fg = AppColors.onSecondaryContainer;
        icon = Icons.check_circle;
      case _AnswerVisualState.wrong:
        bg = AppColors.errorContainer;
        border = AppColors.error;
        letterColor = AppColors.onErrorContainer;
        fg = AppColors.onErrorContainer;
        icon = Icons.cancel;
      case _AnswerVisualState.idle:
        bg = AppColors.surfaceLow;
        border = AppColors.outlineVariant;
        letterColor = AppColors.textVariant;
        fg = AppColors.text;
        icon = null;
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Text(
                '$letter.',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: letterColor,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(fontSize: 14, color: fg),
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 8),
                Icon(icon, size: 18, color: fg),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Screen 5: ExamStatsPage (gi_ng_vi_n_th_ng_k_k_t_qu_sau_khi_thi)
// ---------------------------------------------------------------------------

class _ExamSummaryRow {
  const _ExamSummaryRow({
    required this.code,
    required this.name,
    required this.attempts,
    required this.avgScore,
    required this.minMax,
    required this.passedCount,
    required this.isOpen,
  });

  final String code;
  final String name;
  final int attempts;
  final double avgScore;
  final String minMax;
  final int passedCount;
  final bool isOpen;
}

class _MissedQuestionRow {
  const _MissedQuestionRow({
    required this.rank,
    required this.content,
    required this.examCode,
    required this.wrongRatioLabel,
    required this.wrongPercent,
    required this.isCritical,
  });

  final String rank;
  final String content;
  final String examCode;
  final String wrongRatioLabel;
  final double wrongPercent;
  final bool isCritical;
}

class ExamStatsPage extends StatefulWidget {
  const ExamStatsPage({super.key});

  @override
  State<ExamStatsPage> createState() => _ExamStatsPageState();
}

class _ExamStatsPageState extends State<ExamStatsPage> {
  String _selectedExamCode = 'all';

  static const _exams = [
    _ExamSummaryRow(
      code: 'CS204-GK1',
      name: 'Giữa kỳ Cơ sở dữ liệu (Ca 1)',
      attempts: 342,
      avgScore: 7.42,
      minMax: '2.50 / 9.80',
      passedCount: 289,
      isOpen: true,
    ),
    _ExamSummaryRow(
      code: 'CS204-GK2',
      name: 'Giữa kỳ Cơ sở dữ liệu (Ca 2)',
      attempts: 298,
      avgScore: 7.15,
      minMax: '3.00 / 9.60',
      passedCount: 243,
      isOpen: true,
    ),
    _ExamSummaryRow(
      code: 'IT301-CK1',
      name: 'Cuối kỳ Mạng máy tính',
      attempts: 264,
      avgScore: 6.84,
      minMax: '1.80 / 9.40',
      passedCount: 205,
      isOpen: false,
    ),
    _ExamSummaryRow(
      code: 'SE102-KT1',
      name: 'Kiểm tra Công nghệ phần mềm',
      attempts: 180,
      avgScore: 7.89,
      minMax: '4.00 / 10.00',
      passedCount: 158,
      isOpen: false,
    ),
  ];

  static const _missedQuestions = [
    _MissedQuestionRow(
      rank: '#01',
      content:
          'Xác định bao đóng tập thuộc tính (X)+ khi cho tập phụ thuộc hàm F có 6 quy tắc suy diễn.',
      examCode: 'CS204-GK1',
      wrongRatioLabel: '268 / 342',
      wrongPercent: 78.4,
      isCritical: true,
    ),
    _MissedQuestionRow(
      rank: '#02',
      content:
          'Phân biệt mức cô lập giao dịch REPEATABLE READ và SERIALIZABLE trong tình huống Phantom Read.',
      examCode: 'CS204-GK2',
      wrongRatioLabel: '215 / 298',
      wrongPercent: 72.1,
      isCritical: true,
    ),
    _MissedQuestionRow(
      rank: '#03',
      content:
          'Tính địa chỉ mạng và dải IP khả dụng khi chia subnet mask /26 từ khối 192.168.10.0/24.',
      examCode: 'IT301-CK1',
      wrongRatioLabel: '179 / 264',
      wrongPercent: 67.8,
      isCritical: true,
    ),
    _MissedQuestionRow(
      rank: '#04',
      content:
          'Viết biểu thức đại số quan hệ tương đương phép chia (Division ÷) bằng các phép toán cơ bản.',
      examCode: 'CS204-GK1',
      wrongRatioLabel: '216 / 342',
      wrongPercent: 63.2,
      isCritical: false,
    ),
    _MissedQuestionRow(
      rank: '#05',
      content:
          'Cơ chế kiểm soát tắc nghẽn TCP AIMD khi xảy ra sự kiện 3 Duplicate ACK.',
      examCode: 'IT301-CK1',
      wrongRatioLabel: '156 / 264',
      wrongPercent: 59.1,
      isCritical: false,
    ),
    _MissedQuestionRow(
      rank: '#06',
      content:
          'So sánh chỉ mục B+ Tree và Hash Index khi thực hiện truy vấn theo khoảng giá trị (Range Query).',
      examCode: 'CS204-GK2',
      wrongRatioLabel: '166 / 298',
      wrongPercent: 55.7,
      isCritical: false,
    ),
    _MissedQuestionRow(
      rank: '#07',
      content:
          'Phân biệt quan hệ Aggregation và Composition trong biểu đồ lớp UML.',
      examCode: 'SE102-KT1',
      wrongRatioLabel: '94 / 180',
      wrongPercent: 52.2,
      isCritical: false,
    ),
    _MissedQuestionRow(
      rank: '#08',
      content:
          'Kiểm tra tính bảo toàn phụ thuộc hàm khi tách lược đồ R thành R1 và R2 theo chuẩn BCNF.',
      examCode: 'CS204-GK1',
      wrongRatioLabel: '168 / 342',
      wrongPercent: 49.1,
      isCritical: false,
    ),
    _MissedQuestionRow(
      rank: '#09',
      content:
          'Xác định điểm khác biệt giữa White-box Testing theo độ phủ nhánh và độ phủ điều kiện.',
      examCode: 'SE102-KT1',
      wrongRatioLabel: '81 / 180',
      wrongPercent: 45.0,
      isCritical: false,
    ),
    _MissedQuestionRow(
      rank: '#10',
      content:
          'Thứ tự thực thi logic của các mệnh đề SQL: FROM, WHERE, GROUP BY, HAVING, SELECT, ORDER BY.',
      examCode: 'CS204-GK2',
      wrongRatioLabel: '123 / 298',
      wrongPercent: 41.3,
      isCritical: false,
    ),
  ];

  String _formatInt(int value) {
    final s = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(s[i]);
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final filteredExams = _selectedExamCode == 'all'
        ? _exams
        : _exams.where((e) => e.code == _selectedExamCode).toList();
    final filteredMissed = _selectedExamCode == 'all'
        ? _missedQuestions
        : _missedQuestions
              .where((q) => q.examCode == _selectedExamCode)
              .toList();

    final totalAttempts = filteredExams.fold<int>(
      0,
      (sum, e) => sum + e.attempts,
    );
    final totalPassed = filteredExams.fold<int>(
      0,
      (sum, e) => sum + e.passedCount,
    );
    final avgScore = _selectedExamCode == 'all'
        ? 7.28
        : (filteredExams.first.avgScore);
    final passRate = totalAttempts == 0
        ? 0.0
        : (totalPassed / totalAttempts) * 100;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Section 1: Summary Metrics
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  const Text(
                    'Tổng quan các kỳ thi đã mở',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLowest,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedExamCode,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                        ),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedExamCode = value);
                          }
                        },
                        items: const [
                          DropdownMenuItem(
                            value: 'all',
                            child: Text('Tất cả đề thi đã xuất bản (4 đề)'),
                          ),
                          DropdownMenuItem(
                            value: 'CS204-GK1',
                            child: Text('CS204-GK1 — Giữa kỳ Cơ sở dữ liệu (Ca 1)'),
                          ),
                          DropdownMenuItem(
                            value: 'CS204-GK2',
                            child: Text('CS204-GK2 — Giữa kỳ Cơ sở dữ liệu (Ca 2)'),
                          ),
                          DropdownMenuItem(
                            value: 'IT301-CK1',
                            child: Text('IT301-CK1 — Cuối kỳ Mạng máy tính'),
                          ),
                          DropdownMenuItem(
                            value: 'SE102-KT1',
                            child: Text('SE102-KT1 — Kiểm tra Công nghệ phần mềm'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final threeCols = constraints.maxWidth >= 720;
                  final cards = [
                    _MetricCard(
                      title: 'Tổng số lượt làm bài',
                      value: _formatInt(totalAttempts),
                      note: _selectedExamCode == 'all'
                          ? '+64 lượt nộp bài trong 24 giờ qua'
                          : 'Dữ liệu lọc theo đề $_selectedExamCode',
                      noteColor: AppColors.secondary,
                      icon: Icons.group_outlined,
                      iconColor: AppColors.primary,
                    ),
                    _MetricCard(
                      title: 'Điểm trung bình chung',
                      value: avgScore.toStringAsFixed(2),
                      note: _selectedExamCode == 'all'
                          ? 'Thang điểm 10 · Độ lệch chuẩn: 1.42'
                          : 'Thang điểm 10 · ${filteredExams.first.minMax}',
                      noteColor: AppColors.textVariant,
                      icon: Icons.grading_outlined,
                      iconColor: AppColors.primary,
                    ),
                    _MetricCard(
                      title: 'Tỷ lệ sinh viên đạt (≥ 5.0)',
                      value: '${passRate.toStringAsFixed(1)}%',
                      note:
                          '${_formatInt(totalPassed)} / ${_formatInt(totalAttempts)} lượt thi đạt yêu cầu',
                      noteColor: AppColors.textVariant,
                      icon: Icons.verified_outlined,
                      iconColor: AppColors.secondary,
                    ),
                  ];

                  if (!threeCols) {
                    return Column(
                      children: [
                        cards[0],
                        const SizedBox(height: 16),
                        cards[1],
                        const SizedBox(height: 16),
                        cards[2],
                      ],
                    );
                  }

                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: cards[0]),
                        const SizedBox(width: 24),
                        Expanded(child: cards[1]),
                        const SizedBox(width: 24),
                        Expanded(child: cards[2]),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 40),

              // Section 2: Per-Exam Breakdown Table
              const Text(
                'Số lượt làm bài & Điểm trung bình theo từng đề',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 16),
              _buildExamBreakdownTable(filteredExams),
              const SizedBox(height: 40),

              // Section 3: Top 10 Most Missed Questions
              const Text(
                'Top 10 câu hỏi nhiều sinh viên làm sai nhất',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Xếp hạng theo tỷ lệ trả lời sai từ cao xuống thấp để giảng viên rà soát độ khó hoặc ôn tập lại cho lớp.',
                style: TextStyle(fontSize: 14, color: AppColors.textVariant),
              ),
              const SizedBox(height: 16),
              _buildTopMissedTable(filteredMissed),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExamBreakdownTable(List<_ExamSummaryRow> rows) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 780, maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceLow,
                  border: Border(
                    bottom: BorderSide(color: AppColors.outlineVariant),
                  ),
                ),
                child: const Row(
                  children: [
                    SizedBox(
                      width: 112,
                      child: _TableHeaderCell('Mã đề'),
                    ),
                    Expanded(child: _TableHeaderCell('Tên đề thi')),
                    SizedBox(
                      width: 110,
                      child: _TableHeaderCell(
                        'Lượt làm bài',
                        textAlign: TextAlign.right,
                      ),
                    ),
                    SizedBox(
                      width: 120,
                      child: _TableHeaderCell(
                        'Điểm trung bình',
                        textAlign: TextAlign.right,
                      ),
                    ),
                    SizedBox(
                      width: 150,
                      child: _TableHeaderCell(
                        'Thấp nhất / Cao nhất',
                        textAlign: TextAlign.right,
                      ),
                    ),
                    SizedBox(width: 24),
                    SizedBox(
                      width: 136,
                      child: _TableHeaderCell('Trạng thái'),
                    ),
                  ],
                ),
              ),
              for (int i = 0; i < rows.length; i++)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: i == rows.length - 1
                        ? null
                        : const Border(
                            bottom: BorderSide(color: AppColors.outlineVariant),
                          ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 112,
                        child: Text(
                          rows[i].code,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          rows[i].name,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 110,
                        child: Text(
                          '${rows[i].attempts}',
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: AppColors.text,
                            fontFeatures: _tabularFigures,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 120,
                        child: Text(
                          rows[i].avgScore.toStringAsFixed(2),
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: AppColors.text,
                            fontFeatures: _tabularFigures,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: Text(
                          rows[i].minMax,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: AppColors.textVariant,
                            fontFeatures: _tabularFigures,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      SizedBox(
                        width: 136,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: rows[i].isOpen
                              ? const StatusBadge.success(
                                  label: 'Đang mở thi',
                                  icon: null,
                                )
                              : const StatusBadge.neutral(
                                  label: 'Đã kết thúc',
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopMissedTable(List<_MissedQuestionRow> rows) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 780, maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceLow,
                  border: Border(
                    bottom: BorderSide(color: AppColors.outlineVariant),
                  ),
                ),
                child: const Row(
                  children: [
                    SizedBox(width: 64, child: _TableHeaderCell('Hạng')),
                    Expanded(child: _TableHeaderCell('Nội dung câu hỏi')),
                    SizedBox(width: 16),
                    SizedBox(width: 104, child: _TableHeaderCell('Đề thi')),
                    SizedBox(
                      width: 100,
                      child: _TableHeaderCell(
                        'Số lượt sai',
                        textAlign: TextAlign.right,
                      ),
                    ),
                    SizedBox(width: 24),
                    SizedBox(width: 152, child: _TableHeaderCell('Tỷ lệ sai')),
                  ],
                ),
              ),
              for (int i = 0; i < rows.length; i++)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: i == rows.length - 1
                        ? null
                        : const Border(
                            bottom: BorderSide(color: AppColors.outlineVariant),
                          ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 64,
                        child: Text(
                          rows[i].rank,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: rows[i].isCritical
                                ? AppColors.error
                                : AppColors.textVariant,
                            fontFeatures: _tabularFigures,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          rows[i].content,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.text,
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      SizedBox(
                        width: 104,
                        child: Text(
                          rows[i].examCode,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: AppColors.textVariant,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          rows[i].wrongRatioLabel,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: AppColors.text,
                            fontFeatures: _tabularFigures,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      SizedBox(
                        width: 152,
                        child: Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: rows[i].wrongPercent / 100,
                                  minHeight: 8,
                                  backgroundColor: AppColors.surfaceContainer,
                                  valueColor: AlwaysStoppedAnimation(
                                    rows[i].isCritical
                                        ? AppColors.error
                                        : AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 48,
                              child: Text(
                                '${rows[i].wrongPercent.toStringAsFixed(1)}%',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 12,
                                  color: rows[i].isCritical
                                      ? AppColors.error
                                      : AppColors.text,
                                  fontFeatures: _tabularFigures,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TableHeaderCell extends StatelessWidget {
  const _TableHeaderCell(this.text, {this.textAlign = TextAlign.left});

  final String text;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.textVariant,
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.note,
    required this.noteColor,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String value;
  final String note;
  final Color noteColor;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textVariant,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(icon, size: 22, color: iconColor),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 40,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.75,
                  color: AppColors.text,
                  fontFeatures: _tabularFigures,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                note,
                style: TextStyle(
                  fontSize: 13,
                  color: noteColor,
                  fontFeatures: _tabularFigures,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
