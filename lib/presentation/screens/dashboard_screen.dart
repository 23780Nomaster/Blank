import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../logic/character_provider.dart';
import '../../data/action_types.dart';
import '../widgets/stat_bar.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine status color based on HP
    final character = context.select((CharacterProvider p) => p.character);

    return Scaffold(
      appBar: AppBar(
        title: Text('Status Board', style: GoogleFonts.medievalSharp()),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_edu), // Scroll/Log icon
            onPressed: () {
              // TODO: Open Log/History
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
               // Debug reset
               // Provider.of<CharacterProvider>(context, listen: false).resetCharacter();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Character Header (Level & XP)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Text("LVL ${character.level}", style: Theme.of(context).textTheme.headlineMedium),
                         Text(character.name, style: Theme.of(context).textTheme.titleLarge),
                       ],
                     ),
                     const SizedBox(height: 8),
                     Text("XP: ${character.currentXp.toInt()} / ${character.maxXp.toInt()}"),
                     LinearProgressIndicator(
                       value: character.currentXp / character.maxXp,
                       backgroundColor: Colors.black26,
                       color: Colors.amber, 
                     ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 2. Main Stats (HP, MP, SAN)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    StatBar(
                      label: "HP (Energy)",
                      current: character.currentHp,
                      max: character.maxHp,
                      color: const Color(0xFFD32F2F), // Red
                      icon: Icons.favorite,
                    ),
                    StatBar(
                      label: "MP (Willpower)",
                      current: character.currentMp,
                      max: character.maxMp,
                      color: const Color(0xFF1976D2), // Blue
                      icon: Icons.bolt,
                    ),
                    StatBar(
                      label: "SAN (Mood)",
                      current: character.currentSan,
                      max: character.maxSan,
                      color: const Color(0xFF388E3C), // Green
                      icon: Icons.psychology,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            Text("Quick Actions", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            
            // 3. Action Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _buildActionCard(
                  context,
                  title: "Focus Work",
                  icon: Icons.work,
                  color: Colors.blueGrey,
                  effect: const ActionEffect(
                    mpChange: -15, // Costs Willpower
                    hpChange: -5,  // Costs Energy
                    xpGain: 20,
                  ),
                ),
                _buildActionCard(
                  context,
                  title: "Quick Entertainment",
                  icon: Icons.gamepad,
                  color: Colors.purple,
                  effect: const ActionEffect(
                    hpChange: -2,
                    sanChange: 10, // Restores Mood
                    xpGain: 5,
                  ),
                ),
                _buildActionCard(
                  context,
                  title: "Forced Exercise",
                  icon: Icons.fitness_center,
                  color: Colors.orange,
                  effect: const ActionEffect(
                    hpChange: -20,
                    mpChange: -10, // Unwilling exercise costs MP
                    xpGain: 15,
                  ),
                ),
                _buildActionCard(
                  context,
                  title: "Sleep / Rest",
                  icon: Icons.bedtime,
                  color: Colors.indigo,
                  effect: const ActionEffect(
                    hpChange: 50, // Restores HP
                    mpChange: 5,  // Slow MP recovery
                    sanChange: 5,
                  ),
                ),
                 _buildActionCard(
                  context,
                  title: "Socialize (Draining)",
                  icon: Icons.people,
                  color: Colors.redAccent,
                  effect: const ActionEffect(
                    mpChange: -20,
                    sanChange: -5,
                    hpChange: -10,
                    xpGain: 10,
                  ),
                ),
                _buildActionCard(
                  context,
                  title: "CRISIS MODE",
                  icon: Icons.warning,
                  color: Colors.red[900]!,
                  effect: const ActionEffect(
                    sanChange: -20,
                    hpChange: -10,
                    mpChange: -10,
                  ),
                  isCrisis: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required ActionEffect effect,
    bool isCrisis = false,
  }) {
    return Card(
      color: isCrisis ? Colors.red[900]?.withOpacity(0.3) : Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isCrisis ? Colors.red : color.withOpacity(0.5), width: 1),
      ),
      child: InkWell(
        onTap: () {
          Provider.of<CharacterProvider>(context, listen: false).performAction(effect);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Action Performed: $title")),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            if (effect.mpChange < 0)
              Text("MP ${effect.mpChange.toInt()}", style: const TextStyle(fontSize: 10, color: Colors.blue)),
             if (effect.hpChange > 0)
              Text("HP +${effect.hpChange.toInt()}", style: const TextStyle(fontSize: 10, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
