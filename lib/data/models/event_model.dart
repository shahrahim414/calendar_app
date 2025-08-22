class EventModel {
  final String id;
  final String title;
  final String description;
  final DateTime dateTime;
  final DateTime date; // 🔥 added
  final bool hasReminder;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.hasReminder,
    required this.date,
  });
}
