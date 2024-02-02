import 'package:flutter/material.dart';

import '../../enum/button_color_type_widget.dart';
import '../../theme/app_theme.dart';

class ElevatedButtonWidget extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final ButtonColorTypeWidget? colorType;
  final double? elevation;
  final bool? disabled;
  final bool? isExpanded;
  final bool? withPadding;
  final IconData? iconRight;
  final bool? isLoading;

  const ElevatedButtonWidget({
    Key? key,
    required this.onPressed,
    required this.label,
    this.colorType = ButtonColorTypeWidget.primary,
    this.elevation = 0.0,
    this.disabled = false,
    this.isExpanded = false,
    this.iconRight,
    this.withPadding = true,
    this.isLoading = false,
  }) : super(key: key);

  @override
  State<ElevatedButtonWidget> createState() => ElevatedButtonWidgetState();
}

class ElevatedButtonWidgetState extends State<ElevatedButtonWidget> {
  Color _getColorByType() {
    switch (widget.colorType) {
      case ButtonColorTypeWidget.primary:
        return AppTheme.colorScheme.primary;
      case ButtonColorTypeWidget.secondary:
        return AppTheme.colorScheme.secondary;
      case ButtonColorTypeWidget.danger:
        return AppTheme.colorScheme.error;
      default:
        return AppTheme.colorScheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.withPadding!
          ? const EdgeInsets.only(bottom: 14)
          : const EdgeInsets.all(0),
      child: SizedBox(
        width: widget.isExpanded! ? double.infinity : null,
        child: ElevatedButton(
          onPressed: onPressed(),
          style: ElevatedButton.styleFrom(
            backgroundColor: _getColorByType(),
          ),
          child: Row(
            mainAxisAlignment: widget.iconRight != null
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.center,
            children: [
              if (widget.isLoading!)
                const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                ),
              if (!widget.isLoading!)
                Text(
                  widget.label,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                      ),
                ),
              if (widget.iconRight != null)
                Icon(widget.iconRight, color: Colors.white)
            ],
          ),
        ),
      ),
    );
  }

  _getFixedButtonSize() {
    if (widget.iconRight != null) {
      return const Size(double.infinity, 56);
    }
    return const Size(double.infinity, 48);
  }

  VoidCallback? onPressed() {
    if (widget.isLoading!) {
      return () {};
    }
    if (widget.disabled!) {
      return null;
    }
    return widget.onPressed;
  }
}
