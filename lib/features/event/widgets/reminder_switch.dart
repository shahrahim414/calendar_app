import '../../../data/models/event_model.dart';


class EventRepository {
  final List<EventModel> _events = [];

  List<EventModel> getAllEvents() => _events;

  List<EventModel> getEventsForDate(DateTime date) {
    return _events.where((event) =>
    event.date.year == date.year &&
        event.date.month == date.month &&
        event.date.day == date.day).toList();
  }

  void addEvent(EventModel event) {
    _events.add(event);
  }

  void deleteEvent(String id) {
    _events.removeWhere((event) => event.id == id);
  }
}
