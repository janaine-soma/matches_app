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
    required this.leagueName
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      color: Colors.amber,
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(matchTime),
          ),
          Row(
            mainAxisAlignment: .center,
            children: [
              Text(teamHome),
              Text(' vs. '),
              Text(teamAway),
            ],
          ),
          Text(leagueName)
        ],
      ),
    );
  }
}
