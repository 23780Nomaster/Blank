import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../logic/character_provider.dart';

class InitialSurveyScreen extends StatefulWidget {
  const InitialSurveyScreen({super.key});

  @override
  State<InitialSurveyScreen> createState() => _InitialSurveyScreenState();
}

class _InitialSurveyScreenState extends State<InitialSurveyScreen> {
  int _energyLevel = 5; // 1-10
  int _willpowerLevel = 5; // 1-10
  int _stressLevel = 5; // 1-10 (For Sanity calculation: High stress -> Lower Max SAN?)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Character Creation'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Welcome, Adventurer.',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'Before we begin your journey, we must assess your current attributes. Answer truthfully.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _buildSliderSection(
              title: 'Physical Energy (HP)',
              description: 'How energetic do you feel on an average day? (1 = Exhausted, 10 = Boundless Energy)',
              value: _energyLevel,
              onChanged: (val) => setState(() => _energyLevel = val.round()),
            ),
            _buildSliderSection(
              title: 'Willpower (MP)',
              description: 'How good are you at doing things you dislike? (1 = Procrastinator, 10 = Disciplined)',
              value: _willpowerLevel,
              onChanged: (val) => setState(() => _willpowerLevel = val.round()),
            ),
            _buildSliderSection(
                title: 'Mental State (SAN)',
                description: 'How stable is your mood lately? (1 = High Stress, 10 = Zen Master)',
                value: _stressLevel,
                onChanged: (val) => setState(() => _stressLevel = val.round())
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _completeSurvey,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Text('Begin Journey'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderSection({
    required String title,
    required String description,
    required int value,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(description, style: Theme.of(context).textTheme.bodyMedium),
        Slider(
          value: value.toDouble(),
          min: 1,
          max: 10,
          divisions: 9,
          label: value.toString(),
          activeColor: Theme.of(context).colorScheme.primary,
          onChanged: onChanged,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  void _completeSurvey() {
    // Basic algorithm to determine starting stats
    double maxHp = _energyLevel * 10.0 + 50.0; // Base 50 + up to 100
    double maxMp = _willpowerLevel * 10.0 + 50.0;
    double maxSan = _stressLevel * 10.0 + 50.0;

    Provider.of<CharacterProvider>(context, listen: false).setInitialStats(
      maxHp: maxHp,
      maxMp: maxMp,
      maxSan: maxSan,
    );
  }
}
