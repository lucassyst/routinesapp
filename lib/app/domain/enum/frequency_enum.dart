enum FrequencyEnum {
  daily,
  weekly,
  biweekly,
  monthly;

  static list() => [daily, weekly, biweekly, monthly];

  String get nome {
    switch (this) {
      case FrequencyEnum.daily:
        return 'Diária';
      case FrequencyEnum.weekly:
        return 'Semanal';
      case FrequencyEnum.biweekly:
        return 'Quinzenal';
      case FrequencyEnum.monthly:
        return 'Mensal';
    }
  }

  static FrequencyEnum fromString(String value) {
    switch (value) {
      case 'FrequencyEnum.daily':
        return FrequencyEnum.daily;
      case 'FrequencyEnum.weekly':
        return FrequencyEnum.weekly;
      case 'FrequencyEnum.biweekly':
        return FrequencyEnum.biweekly;
      case 'FrequencyEnum.monthly':
        return FrequencyEnum.monthly;
      default:
        return FrequencyEnum.daily;
    }
  }
}