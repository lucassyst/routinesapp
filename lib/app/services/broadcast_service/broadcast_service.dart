class BroadcastService {
  final List<EventObserver> _observers = [];

  factory BroadcastService() => _this;

  static final BroadcastService _this = BroadcastService._getInstance();

  BroadcastService._getInstance() : super();

  void addObserver(EventObserver observer) {
    _observers.add(observer);
  }

  void removeObserver(EventObserver observer) {
    _observers.remove(observer);
  }

  Future<void> sendBroadcast({Event? event, String? type, dynamic data}) async {
    if (event == null && type == null) {
      return;
    }
    event ??= Event(type: type!, data: data);
    if (_observers.isNotEmpty) {
      final observersCopy = _observers.where((_) => true).toList();
      for (final observer in observersCopy) {
        await observer.onUpdate(event);
      }
    }
  }
}

class EventObserver {
  Future<void> Function(Event event) onUpdate;
  String? routeName;
  EventObserver({required this.onUpdate});
}

class Event {
  static const eventRefreshToken = 'refresh_token';
  static const eventLogout = 'logout';
  static const fetchAppAccess = 'fetch_app_access';

  String? type;
  dynamic data;
  Event({this.type, this.data});
}
