import 'package:flutter/material.dart';
import '../../../data/models/event_model.dart';
import '../../../data/repositories/event_repository.dart';

class DayView extends StatelessWidget {
  final DateTime date;
  final EventRepository repository;

  const DayView({
    super.key,
    required this.date,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ use your repo method
    final List<EventModel> events = repository.getEventsForDate(date);

    if (events.isEmpty) {
      return const Center(
        child: Text(
          "No events for this day",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      );
    }

    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        final EventModel event = events[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            title: Text(event.title),
            subtitle: Text(
              "${event.date.hour}:${event.date.minute.toString().padLeft(2, '0')}",
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                repository.deleteEvent(event.id); // ✅ delete by id
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Event deleted")),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
