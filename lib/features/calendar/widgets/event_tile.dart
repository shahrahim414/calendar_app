import 'package:flutter/material.dart';
import '../../../data/models/event_model.dart';

class EventTile extends StatelessWidget {
  final EventModel event;
  const EventTile({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        title: Text(event.title),
        subtitle: Text(event.description),
        trailing: Text("${event.date.hour}:${event.date.minute.toString().padLeft(2, '0')}"),
      ),
    );
  }
}
