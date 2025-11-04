import 'dart:math';
import 'package:flutter/material.dart';

class RPSGameScreen extends StatefulWidget {
  const RPSGameScreen({super.key});

  @override
  State<RPSGameScreen> createState() => _RPSGameScreenState();
}

class _RPSGameScreenState extends State<RPSGameScreen> {
  final List<String> choices = ["Rock", "Paper", "Scissors"];
  String playerChoice = "";
  String computerChoice = "";
  String result = "";
  int playerScore = 0;
  int computerScore = 0;

  void playGame(String userChoice) {
    final random = Random();
    final compChoice = choices[random.nextInt(3)];

    setState(() {
      playerChoice = userChoice;
      computerChoice = compChoice;
      result = getResult(userChoice, compChoice);
    });
  }

  String getResult(String player, String computer) {
    if (player == computer) return "It's a Draw!";
    if ((player == "Rock" && computer == "Scissors") ||
        (player == "Paper" && computer == "Rock") ||
        (player == "Scissors" && computer == "Paper")) {
      playerScore++;
      return "You Win! 🎉";
    } else {
      computerScore++;
      return "You Lose 😢";
    }
  }

  void resetGame() {
    setState(() {
      playerChoice = "";
      computerChoice = "";
      result = "";
      playerScore = 0;
      computerScore = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text("Rock Paper Scissors"),
        centerTitle: true,
        backgroundColor: Colors.teal[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Make your choice!",
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: choices.map((choice) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  onPressed: () => playGame(choice),
                  child: Text(choice, style: const TextStyle(fontSize: 18)),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
            Text("🧍 You: $playerChoice",
                style: const TextStyle(fontSize: 20, color: Colors.white)),
            Text("💻 Computer: $computerChoice",
                style: const TextStyle(fontSize: 20, color: Colors.white)),
            const SizedBox(height: 20),
            Text(
              result,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.amberAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("You: $playerScore",
                    style:
                        const TextStyle(fontSize: 20, color: Colors.greenAccent)),
                Text("Computer: $computerScore",
                    style:
                        const TextStyle(fontSize: 20, color: Colors.redAccent)),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: resetGame,
              child: const Text("Reset Game",
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
