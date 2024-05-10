enum FrequencyEnum {
  daily,
  weekly,
  biweekly,
  monthly;

  static list() => [daily, weekly, biweekly, monthly];

  String get nome {
    switch (this) {
      case FrequencyEnum.daily:
        return 'Diário';
      case FrequencyEnum.weekly:
        return 'Semanal';
      case FrequencyEnum.biweekly:
        return 'Quinzenal';
      case FrequencyEnum.monthly:
        return 'Mensal';
    }
  }
}