import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../utils/game_provider.dart';
import '../utils/game_data.dart';
import '../models/shape_model.dart';
import '../widgets/shape_painter.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _shadowRotController;
  late AnimationController _resultController;
  late Animation<double> _shadowRot;
  late Animation<double> _resultAnim;
  Timer? _timer;
  int _timeLeft = 30;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _shadowRotController = AnimationController(vsync: this, duration: const Duration(seconds: 12))..repeat();
    _resultController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _shadowRot = Tween<double>(begin: 0, end: 360).animate(_shadowRotController);
    _resultAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _resultController, curve: Curves.bounceOut));
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timeLeft = 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() { _timeLeft--; });
      if (_timeLeft <= 0) {
        t.cancel();
        final provider = context.read<GameProvider>();
        if (!provider.isAnswerSelected) provider.selectAnswer(ShapeType.cube);
      }
    });
  }

  void _onAnswerSelected(ShapeType shape, GameProvider provider) {
    if (provider.isAnswerSelected) return;
    _timer?.cancel();
    provider.selectAnswer(shape);
    _resultController.forward(from: 0);
    if (provider.isCorrect) _confettiController.play();
  }

  void _nextLevel(GameProvider provider) {
    provider.nextLevel();
    _resultController.reset();
    _startTimer();
    setState(() {});
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _shadowRotController.dispose();
    _resultController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    final level = provider.currentLevel;

    if (provider.state.lives <= 0) return _GameOverScreen(provider: provider);

    return Scaffold(
      body: Stack(children: [
        Container(decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)]),
        )),
        SafeArea(
          child: Column(
            children: [
              // TOP BAR (unchanged)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new,
                            color: Colors.white, size: 18),
                      ),
                    ),
                    const Spacer(),
                    Column(
                      children: [
                        Text(
                          'LEVEL ${provider.state.currentLevel + 1}',
                          style: GoogleFonts.orbitron(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                        ),
                        Text(
                          'SCORE: ${provider.state.score}',
                          style: GoogleFonts.orbitron(
                            color: const Color(0xFF4ECDC4),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      children: List.generate(
                        3,
                            (i) => Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Icon(
                            i < provider.state.lives
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: const Color(0xFFFF6B6B),
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 👇 MAKE CONTENT SCROLLABLE AREA
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // TIMER
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: LinearProgressIndicator(
                          value: _timeLeft / 30,
                          backgroundColor: Colors.white12,
                          valueColor: AlwaysStoppedAnimation(
                            _timeLeft > 10
                                ? const Color(0xFF6C63FF)
                                : const Color(0xFFFF6B6B),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          minHeight: 6,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // SHADOW
                      AnimatedBuilder(
                        animation: _shadowRot,
                        builder: (_, __) => Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Center(
                            child: ShapeWidget(
                              shapeType: level.correctShape,
                              color: GameData.shapes[level.correctShape]!.color,
                              isShadow: true,
                              rotationAngle:
                              level.rotationAngle + (_shadowRot.value * 0.1),
                              size: 130,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Match the shadow!',
                        style: GoogleFonts.nunito(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // GRID (IMPORTANT: keep shrinkWrap true)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount:
                          level.options.length <= 3 ? level.options.length : 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1,
                          children: level.options.map((shape) {
                            final shapeData = GameData.shapes[shape]!;
                            final isSelected = provider.selectedAnswer == shape;
                            final isCorrect = shape == level.correctShape;

                            Color borderColor = Colors.white24;

                            if (provider.isAnswerSelected) {
                              if (isCorrect) {
                                borderColor = const Color(0xFF6BCB77);
                              } else if (isSelected) {
                                borderColor = const Color(0xFFFF6B6B);
                              }
                            }

                            return GestureDetector(
                              onTap: () => _onAnswerSelected(shape, provider),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.07),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: borderColor, width: 1.5),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ShapeWidget(
                                      shapeType: shape,
                                      color: shapeData.color,
                                      size: 70,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(shapeData.name,
                                        style: GoogleFonts.nunito(
                                            color: Colors.white70, fontSize: 13)),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // HINT BUTTON
                      if (!provider.isAnswerSelected)
                        GestureDetector(
                          onTap: provider.state.hintsRemaining > 0
                              ? () => provider.useHint()
                              : null,
                          child: Container(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'HINT (${provider.state.hintsRemaining})',
                              style: GoogleFonts.orbitron(color: Color(0xFFFFD93D)),
                            ),
                          ),
                        ),

                      const SizedBox(height: 10),

                      // RESULT (IMPORTANT: prevents overflow)
                      if (provider.showResult)
                        _ResultBanner(
                          isCorrect: provider.isCorrect,
                          onNext: () => _nextLevel(provider),
                          points: provider.isCorrect ? 100 : 0,
                        ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Align(alignment: Alignment.topCenter,
            child: ConfettiWidget(confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive, shouldLoop: false,
                colors: const [Color(0xFF6C63FF), Color(0xFF4ECDC4), Color(0xFFFFD93D), Color(0xFFFF6B6B)],
                numberOfParticles: 30)),
      ]),
    );
  }
}

class _ResultBanner extends StatelessWidget {
  final bool isCorrect;
  final VoidCallback onNext;
  final int points;
  const _ResultBanner({required this.isCorrect, required this.onNext, required this.points});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: isCorrect ? const Color(0xFF6BCB77).withOpacity(0.15) : const Color(0xFFFF6B6B).withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isCorrect ? const Color(0xFF6BCB77) : const Color(0xFFFF6B6B), width: 1.5)),
        child: Row(children: [
          Text(isCorrect ? '🎉' : '😅', style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(isCorrect ? 'CORRECT!' : 'WRONG!',
                style: GoogleFonts.orbitron(color: isCorrect ? const Color(0xFF6BCB77) : const Color(0xFFFF6B6B),
                    fontSize: 16, fontWeight: FontWeight.w700)),
            Text(isCorrect ? '+$points points' : 'Keep trying!',
                style: GoogleFonts.nunito(color: Colors.white60, fontSize: 13)),
          ])),
          GestureDetector(onTap: onNext,
              child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF4ECDC4)]),
                      borderRadius: BorderRadius.circular(14)),
                  child: Text(isCorrect ? 'NEXT →' : 'RETRY',
                      style: GoogleFonts.orbitron(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)))),
        ]));
  }
}

class _GameOverScreen extends StatelessWidget {
  final GameProvider provider;
  const _GameOverScreen({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            decoration: const BoxDecoration(gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)])),
            child: SafeArea(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text('💀', style: TextStyle(fontSize: 80)),
              const SizedBox(height: 20),
              Text('GAME OVER', style: GoogleFonts.orbitron(color: const Color(0xFFFF6B6B), fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: 4)),
              const SizedBox(height: 16),
              Text('Score: ${provider.state.score}', style: GoogleFonts.orbitron(color: Colors.white, fontSize: 24)),
              Text('Best: ${provider.state.highScore}', style: GoogleFonts.orbitron(color: const Color(0xFFFFD93D), fontSize: 18)),
              const SizedBox(height: 40),
              GestureDetector(onTap: () {
                provider.restartGame();
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const GameScreen()));
              }, child: Container(width: 200, height: 54,
                  decoration: BoxDecoration(color: const Color(0xFF6C63FF), borderRadius: BorderRadius.circular(27),
                      boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.4), blurRadius: 15)]),
                  child: Center(child: Text('PLAY AGAIN', style: GoogleFonts.orbitron(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 2))))),
              const SizedBox(height: 16),
              GestureDetector(onTap: () => Navigator.popUntil(context, (r) => r.isFirst),
                  child: Container(width: 200, height: 54,
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(27)),
                      child: Center(child: Text('HOME', style: GoogleFonts.orbitron(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 2))))),
            ])))));
  }
}