import 'package:flutter/material.dart';

class GameCard extends StatelessWidget {
  final String teamHomeLogo;
  final String teamHome;
  final String teamAwayLogo;
  final String teamAway;
  final String matchTime;
  final String leagueName;

  const GameCard({
    super.key,
    required this.teamHomeLogo,
    required this.teamHome,
    required this.teamAwayLogo,
    required this.teamAway,
    required this.matchTime,
    required this.leagueName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 30, 10),
        child: Row(
          children: [
            //Teams
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(teamHomeLogo, width: 40, height: 40),
                      SizedBox(width: 10),
                      Text(teamHome),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(teamAwayLogo, width: 40, height: 40),
                      SizedBox(width: 10),
                      Text(teamAway),
                    ],
                  ),
                ],
              ),
            ),
            // Time + League
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(matchTime,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12)
                  ),
                  Text(leagueName,
                      style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
            //Where to watch
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Where to watch', style: const TextStyle(fontWeight: FontWeight.w700)),
                  Text('HBO'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
