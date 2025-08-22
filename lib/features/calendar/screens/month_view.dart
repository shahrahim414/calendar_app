import 'package:flutter/material.dart';

import '../../../data/repositories/event_repository.dart';

class MonthView extends StatelessWidget {
  final DateTime currentDate;
  final Function(DateTime) onDaySelected;
  final EventRepository repository;

  const MonthView({
    super.key,
    required this.currentDate,
    required this.onDaySelected,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    DateTime firstDayOfMonth = DateTime(currentDate.year, currentDate.month, 1);
    DateTime lastDayOfMonth = DateTime(currentDate.year, currentDate.month + 1, 0);
    int startWeekday = firstDayOfMonth.weekday;

    List<Widget> dayWidgets = [];

    // Empty slots
    for (int i = 1; i < startWeekday; i++) {
      dayWidgets.add(const SizedBox.shrink());
    }

    // Days
    for (int day = 1; day <= lastDayOfMonth.day; day++) {
      DateTime date = DateTime(currentDate.year, currentDate.month, day);
      bool isToday = DateTime.now().day == day &&
          DateTime.now().month == currentDate.month &&
          DateTime.now().year == currentDate.year;

      final events = repository.getEventsForDate(date);

      dayWidgets.add(
        GestureDetector(
          onTap: () => onDaySelected(date),
          child: Container(
            margin: const EdgeInsets.all(4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: isToday ? Colors.blue : Colors.transparent,
                  child: Text(
                    day.toString(),
                    style: TextStyle(
                      color: isToday ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                if (events.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 2),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 7,
      children: dayWidgets,
    );
  }
}
