import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Localization {
  static Future<void> ensureInitialized() async {
    await EasyLocalization.ensureInitialized();
  }
}

extension BuildContextEasyLocalizationExtension on BuildContext {
  Locale get locale => EasyLocalization.of(this)!.locale;

  Future<void> setLocale(Locale val) async =>
      EasyLocalization.of(this)!.setLocale(val);

  List<Locale> get supportedLocales =>
      EasyLocalization.of(this)!.supportedLocales;

  Locale? get fallbackLocale => EasyLocalization.of(this)!.fallbackLocale;

  List<LocalizationsDelegate> get localizationDelegates =>
      EasyLocalization.of(this)!.delegates;

  Future<void> deleteSaveLocale() =>
      EasyLocalization.of(this)!.deleteSaveLocale();

  Locale get deviceLocale => EasyLocalization.of(this)!.deviceLocale;

  Future<void> resetLocale() => EasyLocalization.of(this)!.resetLocale();
}

extension LocalizationExtension on String {
  String translate({
    List<String>? args,
    Map<String, String>? namedArgs,
    String? gender,
  }) {
    return this.tr(args: args, namedArgs: namedArgs, gender: gender);
  }
}

extension DateFormatExtension on DateTime {
  String format(String format) {
    return DateFormat(format).format(this);
  }
}

class LocalizationWidget extends StatefulWidget {
  final Widget child;

  const LocalizationWidget({Key? key, required this.child}) : super(key: key);

  @override
  State<LocalizationWidget> createState() => _LocalizationWidgetState();
}

class _LocalizationWidgetState extends State<LocalizationWidget> {
  Widget get child => widget.child;

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('pt', 'BR'),
        Locale('es', 'ES')
      ],
      path: 'assets/translations',
      child: child,
    );
  }
}
