import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeekView extends StatelessWidget {
  final DateTime currentDate;
  final Function(DateTime) onDaySelected;

  const WeekView({
    super.key,
    required this.currentDate,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    DateTime startOfWeek = currentDate.subtract(Duration(days: currentDate.weekday - 1));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(7, (index) {
        DateTime day = startOfWeek.add(Duration(days: index));
        bool isToday = DateTime.now().day == day.day &&
            DateTime.now().month == day.month &&
            DateTime.now().year == day.year;

        return GestureDetector(
          onTap: () => onDaySelected(day),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isToday ? Colors.blue : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(DateFormat.E().format(day)), // Mon, Tue, ...
                Text(
                  day.day.toString(),
                  style: TextStyle(color: isToday ? Colors.white : Colors.black),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
