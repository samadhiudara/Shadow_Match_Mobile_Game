import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/game_provider.dart';
import 'game_screen.dart';
import 'levels_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _floatController;
  late Animation<double> _pulseAnim;
  late Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _floatController = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _floatAnim = Tween<double>(begin: -10, end: 10).animate(CurvedAnimation(parent: _floatController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)]),
        ),
        child: SafeArea(
          child: Column(children: [
            const SizedBox(height: 40),
            AnimatedBuilder(
              animation: _floatAnim,
              builder: (context, child) => Transform.translate(offset: Offset(0, _floatAnim.value), child: child),
              child: Column(children: [
                Text('SHADOW', style: GoogleFonts.orbitron(fontSize: 42, fontWeight: FontWeight.w900,
                    color: Colors.white, letterSpacing: 8, shadows: [Shadow(color: const Color(0xFF6C63FF).withOpacity(0.8), blurRadius: 20)])),
                Text('MATCH', style: GoogleFonts.orbitron(fontSize: 42, fontWeight: FontWeight.w900,
                    color: const Color(0xFF6C63FF), letterSpacing: 8, shadows: [Shadow(color: const Color(0xFF6C63FF).withOpacity(0.8), blurRadius: 30)])),
                const SizedBox(height: 8),
                Text('Can you match the shadow?', style: GoogleFonts.nunito(color: Colors.white60, fontSize: 16, letterSpacing: 2)),
              ]),
            ),
            const SizedBox(height: 50),
            // Score stats
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _StatChip(icon: Icons.emoji_events, label: 'Best', value: '${provider.state.highScore}', color: const Color(0xFFFFD93D)),
              const SizedBox(width: 16),
              _StatChip(icon: Icons.layers, label: 'Level', value: '${provider.state.currentLevel + 1}', color: const Color(0xFF6C63FF)),
            ]),
            const SizedBox(height: 40),
            AnimatedBuilder(
              animation: _pulseAnim,
              builder: (context, child) => Transform.scale(scale: _pulseAnim.value, child: child),
              child: GestureDetector(
                onTap: () {
                  provider.resetForNewGame();
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const GameScreen()));
                },
                child: Container(
                  width: 200, height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF4ECDC4)]),
                    boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.5), blurRadius: 20, spreadRadius: 2)],
                  ),
                  child: Center(child: Text('PLAY NOW', style: GoogleFonts.orbitron(
                      color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 3))),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LevelsScreen())),
              child: Text('LEVEL SELECT', style: GoogleFonts.orbitron(color: Colors.white54, fontSize: 13, letterSpacing: 2)),
            ),
          ]),
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatChip({required this.icon, required this.label, required this.value, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: GoogleFonts.nunito(color: Colors.white54, fontSize: 11, letterSpacing: 1)),
          Text(value, style: GoogleFonts.orbitron(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ]),
      ]),
    );
  }
}