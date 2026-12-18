import 'package:flutter/material.dart';
import 'package:matches_app/game_card.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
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
  DateTime selectedDate = DateTime.now();
  String timeZone = DateTime.now().timeZoneName;

  String get selectedDateAsString =>
      DateFormat('yyyy-MM-dd').format(selectedDate);
  List<Map<String, dynamic>> fixtures = [];

  void _onDaySelected(DateTime day, DateTime focusedDay) async {
    setState(() {
      selectedDate = day;
    });
    final result = await FootballApi().getFixtures(
      selectedDateAsString,
      timeZone,
    );
    setState(() {
      fixtures = result;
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
            style: TextStyle(letterSpacing: 2, color: Colors.white),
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
                selectedDayPredicate: ((day) => isSameDay(day, selectedDate)),
                focusedDay: selectedDate,
                firstDay: DateTime(2000, 1, 1),
                lastDay: DateTime(2036, 1, 1),
                onDaySelected: _onDaySelected,
              ),
            ),
            SizedBox(height: 10,),
            Container(
              width: double.infinity,
              color: Colors.black12,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  'Events for ${DateFormat('MMMM d, yyyy').format(selectedDate)}',
                textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.w600),),
              ),
            ),
            const SizedBox(height: 30,),
            const GameCard(
              teamHomeLogo: 'assets/images/2.jpg',
              teamHome: 'Eintracht',
              teamAwayLogo: 'assets/images/2.jpg',
              teamAway: 'Borussia',
              matchTime: '19:00',
              leagueName: 'Bundesliga'
            ),
            const SizedBox(height: 30,),
    const GameCard(
    teamHomeLogo: 'assets/images/2.jpg',
    teamHome: 'Bayern',
    teamAwayLogo: 'assets/images/2.jpg',
    teamAway: 'Bremen',
    matchTime: '14:00',
    leagueName: 'Bundesliga')
          ],
        ),
      ),
    );
  }
}
