import 'dart:ui';

import 'package:flutter/material.dart';

blurredDialogWidget({
  required Widget child,
  required List<Widget> actions,
  required BuildContext context,
  required Function(BuildContext context) getDialogContext,
  EdgeInsetsGeometry? contentPadding = const EdgeInsets.all(16),
  MainAxisAlignment? actionsAlignment = MainAxisAlignment.center,
  double height = 125,
}) {
  showDialog(
    useSafeArea: false,
    context: context,
    barrierColor: Colors.transparent,
    builder: (dialogContext) {
      getDialogContext(dialogContext);
      return ClipRect(
        child: Container(
          height: height,
          color: Colors.transparent,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              color: const Color(0x99000000),
              child: AlertDialog(
                actionsAlignment: actionsAlignment,
                contentPadding: contentPadding,
                content: child,
                actionsPadding: const EdgeInsets.only(bottom: 10),
                actions: actions,
              ),
            ),
          ),
        ),
      );
    },
  );
}
