import 'package:flutter/material.dart';
import '../components/score_cw.dart';

class ScoreBoard extends StatefulWidget {
  const ScoreBoard({super.key});

  @override
  State<ScoreBoard> createState() => _ScoreBoardState();
}

class _ScoreBoardState extends State<ScoreBoard> {
  Color backgroundTeamWin = Colors.white;

  void setTeamWin (Color color) {
    setState(() {
      backgroundTeamWin = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Score Board"), centerTitle: true,),
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomWidgetScoreBoard(
              title: "TEAM A",
              color: Colors.redAccent,
              setTeamWin: setTeamWin,
            ),
            SizedBox(height: 10),
            CustomWidgetScoreBoard(
              title: "TEAM B",
              color: Colors.blueAccent,
              setTeamWin: setTeamWin,
            ),
          ],
        ),
      ),
    );
  }
}
