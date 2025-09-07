import 'package:flutter/material.dart';
import 'package:asher_app_customer/core/helpers/sizer_hleper.dart';
import 'package:asher_app_customer/core/themes/app_colors.dart';

enum DialogType { success, error, warning, info, confirmation, custom }

class CustomShowDialog extends StatefulWidget {
  const CustomShowDialog({
    super.key,
    required this.title,
    required this.subTitle,
    required this.onPressedDialogButton,
    this.onDismiss,
    this.type = DialogType.confirmation,
    this.primaryButtonText = "Confirm",
    this.secondaryButtonText = "Cancel",
    this.icon,
    this.primaryColor,
    this.backgroundColor,
    this.showCloseButton = true,
    this.singleButton = false,
  });

  final String title;
  final String subTitle;
  final VoidCallback onPressedDialogButton;
  final VoidCallback? onDismiss;
  final DialogType type;
  final String primaryButtonText;
  final String secondaryButtonText;
  final IconData? icon;
  final Color? primaryColor;
  final Color? backgroundColor;
  final bool showCloseButton;
  final bool singleButton;

  @override
  State<CustomShowDialog> createState() => _CustomShowDialogState();
}

class _CustomShowDialogState extends State<CustomShowDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _positionAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  // Get appropriate colors based on dialog type
  Color get _primaryColor {
    if (widget.primaryColor != null) return widget.primaryColor!;

    switch (widget.type) {
      case DialogType.success:
        return Colors.green;
      case DialogType.error:
        return Colors.red;
      case DialogType.warning:
        return Colors.orange;
      case DialogType.info:
        return Colors.blue;
      case DialogType.confirmation:
        return AppColors.primary;
      default:
        return AppColors.primary;
    }
  }

  Color get _backgroundColor => widget.backgroundColor ?? Colors.white;
  Color get _textColor => Colors.black87;
  Color get _secondaryTextColor => Colors.black54;
  Color get _iconColor => Colors.black54;

  // Get appropriate icon based on dialog type
  IconData get _icon {
    if (widget.icon != null) return widget.icon!;

    switch (widget.type) {
      case DialogType.success:
        return Icons.check_circle_outline;
      case DialogType.error:
        return Icons.error_outline;
      case DialogType.warning:
        return Icons.warning_amber_outlined;
      case DialogType.info:
        return Icons.info_outline;
      case DialogType.confirmation:
        return Icons.help_outline;
      default:
        return Icons.info_outline;
    }
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _positionAnimation = Tween<double>(begin: -1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: const ElasticOutCurve(0.7)),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.2, curve: Curves.easeInCubic),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 1.0, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();
  }

  Future<void> _dismissDialog() async {
    await _controller.reverse();
    widget.onDismiss?.call();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _onPressDialog() async {
    await _controller.reverse();
    widget.onPressedDialogButton.call();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            _positionAnimation.value * SizerHelper.designHeight * 0.5,
          ),
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 12,
              insetPadding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: _backgroundColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header with close button
                    if (widget.showCloseButton)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.close,
                              size: 24,
                              color: _iconColor,
                            ),
                            onPressed: _dismissDialog,
                            splashRadius: 20,
                          ),
                        ],
                      ),

                    // Title and content
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          // Icon for visual appeal
                          Icon(
                            _icon,
                            size: 48,
                            color: _primaryColor.withOpacity(0.7),
                          ),

                          const SizedBox(height: 16),
                          Text(
                            widget.title,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: _primaryColor,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 12),

                          // Subtitle
                          Text(
                            widget.subTitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: _secondaryTextColor,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Buttons row
                          if (widget.singleButton)
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 10,
                                ),
                                backgroundColor: _primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 0,
                              ),
                              onPressed: _onPressDialog,
                              child: Text(
                                widget.primaryButtonText,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          else
                            Row(
                              children: [
                                // Cancel button
                                Expanded(
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      side: BorderSide(color: _primaryColor),
                                    ),
                                    onPressed: _dismissDialog,
                                    child: Text(
                                      widget.secondaryButtonText,
                                      style: TextStyle(color: _primaryColor),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 16),

                                // Confirm button
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      backgroundColor: _primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      elevation: 0,
                                    ),
                                    onPressed: _onPressDialog,
                                    child: Text(
                                      widget.primaryButtonText,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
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
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
