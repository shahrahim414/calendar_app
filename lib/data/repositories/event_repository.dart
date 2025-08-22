import '../models/event_model.dart';

class EventRepository {
  final List<EventModel> _events = [];

  // Add event
  void addEvent(EventModel event) {
    _events.add(event);
  }

  // Delete event by id
  void deleteEvent(String id) {
    _events.removeWhere((e) => e.id == id);
  }

  // ✅ Get events for a specific date
  List<EventModel> getEventsForDate(DateTime date) {
    return _events.where((event) =>
    event.date.year == date.year &&
        event.date.month == date.month &&
        event.date.day == date.day).toList();
  }

  // Get all events
  List<EventModel> getAllEvents() {
    return _events;
  }
}
