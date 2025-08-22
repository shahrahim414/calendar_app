import 'package:calendar_app/features/calendar/screens/week_view.dart';
import 'package:flutter/material.dart';

import '../../../data/repositories/event_repository.dart';
import '../../event/screens/add_event_screen.dart';
import '../widgets/calendar_header.dart';
import 'day_view.dart';
import 'month_view.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime currentDate = DateTime.now();
  String viewType = "month"; // month, week, day

  final EventRepository repository = EventRepository();

  void _onDaySelected(DateTime date) {
    setState(() {
      currentDate = date;
      viewType = "day";
    });
  }

  void _refreshEvents() {
    setState(() {}); // re-render to show new events
  }

  @override
  Widget build(BuildContext context) {
    Widget calendarView;

    if (viewType == "month") {
      calendarView = MonthView(
        currentDate: currentDate,
        onDaySelected: _onDaySelected,
        repository: repository,
      );
    } else if (viewType == "week") {
      calendarView = WeekView(
        currentDate: currentDate,
        onDaySelected: _onDaySelected,
      );
    } else {
      calendarView = DayView(
        date: currentDate,
        repository: repository,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Calendar"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) => setState(() => viewType = value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: "month", child: Text("Month View")),
              PopupMenuItem(value: "week", child: Text("Week View")),
              PopupMenuItem(value: "day", child: Text("Day View")),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          CalendarHeader(
            currentDate: currentDate,
            onPrev: () {
              setState(() {
                if (viewType == "month") {
                  currentDate = DateTime(
                    currentDate.year,
                    currentDate.month - 1,
                    1,
                  );
                } else if (viewType == "week") {
                  currentDate = currentDate.subtract(const Duration(days: 7));
                } else {
                  currentDate = currentDate.subtract(const Duration(days: 1));
                }
              });
            },
            onNext: () {
              setState(() {
                if (viewType == "month") {
                  currentDate = DateTime(
                    currentDate.year,
                    currentDate.month + 1,
                    1,
                  );
                } else if (viewType == "week") {
                  currentDate = currentDate.add(const Duration(days: 7));
                } else {
                  currentDate = currentDate.add(const Duration(days: 1));
                }
              });
            },
          ),
          Expanded(child: calendarView),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEventScreen(
                repository: repository,
                onEventAdded: _refreshEvents,
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
