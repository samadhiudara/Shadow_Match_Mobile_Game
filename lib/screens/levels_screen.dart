import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/game_provider.dart';
import '../utils/game_data.dart';
import '../models/shape_model.dart';
import 'game_screen.dart';

class LevelsScreen extends StatelessWidget {
  const LevelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)])),
        child: SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.all(16),
              child: Row(children: [
                GestureDetector(onTap: () => Navigator.pop(context),
                    child: Container(padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18))),
                const SizedBox(width: 16),
                Text('SELECT LEVEL', style: GoogleFonts.orbitron(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 2)),
              ])),
          Expanded(child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, mainAxisSpacing: 12, crossAxisSpacing: 12),
              itemCount: GameData.levels.length,
              itemBuilder: (context, i) {
                final level = GameData.levels[i];
                final isCompleted = provider.state.levelsCompleted[i];
                final isUnlocked = i <= provider.state.currentLevel;
                final color = switch(level.difficulty) {
                  Difficulty.easy => const Color(0xFF6BCB77),
                  Difficulty.medium => const Color(0xFFFFD93D),
                  Difficulty.hard => const Color(0xFFFF6B6B),
                };
                return GestureDetector(
                    onTap: isUnlocked ? () {
                      provider.state.currentLevel = i;
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const GameScreen()));
                    } : null,
                    child: AnimatedContainer(duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                            color: isUnlocked ? color.withOpacity(0.15) : Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: isCompleted ? color : isUnlocked ? color.withOpacity(0.4) : Colors.white12,
                                width: isCompleted ? 2 : 1)),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          if (!isUnlocked)
                            const Icon(Icons.lock_outline, color: Colors.white30, size: 20)
                          else
                            Text('${i + 1}', style: GoogleFonts.orbitron(color: isCompleted ? color : Colors.white,
                                fontSize: 16, fontWeight: FontWeight.w700)),
                          if (isCompleted) Icon(Icons.star, color: color, size: 16),
                        ])));
              })),
          Padding(padding: const EdgeInsets.all(16),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                _dot(const Color(0xFF6BCB77), 'Easy'),
                const SizedBox(width: 16),
                _dot(const Color(0xFFFFD93D), 'Medium'),
                const SizedBox(width: 16),
                _dot(const Color(0xFFFF6B6B), 'Hard'),
              ])),
        ])),
      ),
    );
  }

  Widget _dot(Color c, String l) => Row(children: [
    Container(width: 10, height: 10, decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
    const SizedBox(width: 6),
    Text(l, style: const TextStyle(color: Colors.white54, fontSize: 13)),
  ]);
}