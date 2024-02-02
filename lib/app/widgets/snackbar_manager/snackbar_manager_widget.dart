import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum SnackbarManagerType {
  error,
  success,
  info,
}

class SnackbarManagerMessage {
  String message;
  SnackbarManagerType type;

  SnackbarManagerMessage({
    required this.message,
    this.type = SnackbarManagerType.error,
  });
}

class SnackbarManagerWidget {
  static showMessage(BuildContext context, SnackbarManagerMessage message) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger.removeCurrentSnackBar();
    switch (message.type) {
      case SnackbarManagerType.error:
        showError(context, message.message, messenger);
        break;
      case SnackbarManagerType.success:
        showSuccess(context, message.message, messenger);
        break;
      case SnackbarManagerType.info:
        showInfo(context, message.message, messenger);
        break;
    }
  }

  static showError(BuildContext context, String message, messenger) {
    SnackBar snackBar = SnackBar(
      backgroundColor: Theme.of(context).colorScheme.error,
      duration: const Duration(seconds: 5),
      action: SnackBarAction(
        label: 'labels.close'.tr(),
        textColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
      content: SizedBox(
        height: 60,
        child: Row(
          children: [
            const Icon(
              Icons.error,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                message,
                textAlign: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
    );
    messenger.showSnackBar(snackBar);
  }

  static showSuccess(BuildContext context, String message, messenger) {
    SnackBar snackBar = SnackBar(
      backgroundColor: Theme.of(context).colorScheme.primary,
      duration: const Duration(seconds: 5),
      action: SnackBarAction(
        label: 'labels.close'.tr(),
        textColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
      content: SizedBox(
        height: 60,
        child: Row(
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                message,
                textAlign: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
    );
    messenger.showSnackBar(snackBar);
  }

  static showInfo(BuildContext context, String message, messenger) {
    SnackBar snackBar = SnackBar(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      duration: const Duration(seconds: 5),
      action: SnackBarAction(
        label: 'labels.close'.tr(),
        textColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
      content: SizedBox(
        height: 60,
        child: Row(
          children: [
            const Icon(
              Icons.info,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                message,
                textAlign: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
    );
    messenger.showSnackBar(snackBar);
  }
}
