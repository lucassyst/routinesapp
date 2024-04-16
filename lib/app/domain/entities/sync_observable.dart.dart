class SyncParamObservable {
  String uuid;
  void Function(SyncValue) callback;

  SyncParamObservable({required this.uuid, required this.callback});
}

class SyncValue {
  int tasks;
  int goals;

  SyncValue({this.tasks = 0, this.goals = 0});
}

class SyncAvailabilityObservable {
  SyncValue value = SyncValue();

  factory SyncAvailabilityObservable() => _this;

  static final SyncAvailabilityObservable _this = SyncAvailabilityObservable._getInstance();

  SyncAvailabilityObservable._getInstance() : super();

  final List<SyncParamObservable> _observers = [];

  subscribe(SyncParamObservable syncParamObservable) {
    bool alreadyExists = _observers
        .any((observable) => observable.uuid == syncParamObservable.uuid);
    if (alreadyExists) {
      return;
    }
    _observers.add(syncParamObservable);
  }

  void unsubscribe(String uuid) {
    _observers.removeWhere((subscriber) => subscriber.uuid == uuid);
  }

  void notify({int? taskValue, int? goalValue}) {
    bool hasChanges = false;
    if (taskValue == null &&
        goalValue == null) {
      return;
    }
    if (taskValue != null && taskValue != value.tasks) {
      value.tasks = taskValue;
      hasChanges = true;
    }
    if (goalValue != null && goalValue != value.goals) {
      value.goals = goalValue;
      hasChanges = true;
    }
    if (hasChanges) {
      _notify(value);
    }
  }

  void _notify(SyncValue value) {
    for (var observer in _observers) {
      observer.callback(value);
    }
  }
}
