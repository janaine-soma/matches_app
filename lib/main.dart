import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:matches_app/football_api.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  DateTime today = DateTime.now();
  String get todayAsString => today.toString();
  String timeZone = DateTime.now().timeZoneName;


  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      today = day;
    });

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "Today's Soccer Matches",
            style: TextStyle(letterSpacing: 2, color: Colors.white)
          ),
          backgroundColor: Colors.blueGrey,
        ),
        body: Column(
          children: [
            Material(
              child: TableCalendar(
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                availableGestures: AvailableGestures.all,
                selectedDayPredicate: ((day) => isSameDay(day, today)),
                focusedDay: today,
                firstDay: DateTime(2026, 1, 1),
                lastDay: DateTime(2036, 1, 1),
                onDaySelected: _onDaySelected,
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  'Events for ${DateFormat('MMMM d, yyyy').format(today)}',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
