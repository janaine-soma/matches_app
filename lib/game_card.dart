import 'package:flutter/material.dart';

class GameCard extends StatelessWidget {
  final String teamHome;
  final String teamAway;
  final String matchTime;
  final String leagueName;

  const GameCard({
    super.key,
    required this.teamHome,
    required this.teamAway,
    required this.matchTime,
    required this.leagueName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20,30,20,30),
        child: Row(
          children: [
            Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(teamHome),
                  Text(teamAway)]),
            //VerticalDivider( width: 20, thickness: 3, color: Colors.lightBlueAccent,),
            SizedBox(width: 150),
            Column(
              crossAxisAlignment: .end,
              children: [
                Text(matchTime, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                Text(leagueName, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
