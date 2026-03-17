import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../data/character.dart';
import '../data/action_types.dart';
import 'dart:math';

class CharacterProvider with ChangeNotifier {
  Character _character = Character();
  bool _isInitialized = false;

  Character get character => _character;
  bool get isInitialized => _isInitialized;

  CharacterProvider() {
    _loadCharacter();
  }

  Future<void> _loadCharacter() async {
    final prefs = await SharedPreferences.getInstance();
    final characterString = prefs.getString('character_data');
    if (characterString != null) {
      try {
        _character = Character.fromJson(jsonDecode(characterString));
        _isInitialized = true; // Assume initialized if data exists, might need a specific flag
      } catch (e) {
        // Handle error or reset
      }
    } else {
      // First run, maybe redirect to survey
    }
    notifyListeners();
  }

  Future<void> _saveCharacter() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('character_data', jsonEncode(_character.toJson()));
    notifyListeners();
  }

  void setInitialStats({
    required double maxHp,
    required double maxMp,
    required double maxSan,
  }) {
    _character = _character.copyWith(
      maxHp: maxHp,
      currentHp: maxHp,
      maxMp: maxMp,
      currentMp: maxMp,
      maxSan: maxSan,
      currentSan: maxSan,
    );
    _isInitialized = true;
    _saveCharacter();
  }

  void performAction(ActionEffect effect) {
    // Apply changes
    double newHp = (_character.currentHp + effect.hpChange).clamp(0.0, _character.maxHp);
    double newMp = (_character.currentMp + effect.mpChange).clamp(0.0, _character.maxMp);
    double newSan = (_character.currentSan + effect.sanChange).clamp(0.0, _character.maxSan);
    
    // XP and Level Up Logic
    double newXp = _character.currentXp + effect.xpGain;
    int newLevel = _character.level;
    double newMaxXp = _character.maxXp;

    // Simple level up logic: if XP > MaxXP, Level Up, Increase MaxXP
    if (newXp >= _character.maxXp) {
      newXp = newXp - _character.maxXp;
      newLevel += 1;
      newMaxXp = (newMaxXp * 1.2).floorToDouble(); // 20% harder each level
      
      // Bonus stats on level up?
      // For MVP, lets just heal fully on level up or give a small boost
      newHp = _character.maxHp; 
      newMp = _character.maxMp;
    }

    _character = _character.copyWith(
      currentHp: newHp,
      currentMp: newMp,
      currentSan: newSan,
      currentXp: newXp,
      level: newLevel,
      maxXp: newMaxXp,
    );
    
    _checkForDebuffs();
    _saveCharacter();
  }

  void _checkForDebuffs() {
    // Implement logic for low stats affecting others
    // E.g. Low SAN increases HP/MP decay
    // For MVP, we can just trigger UI warnings or "Crisis Mode" flags here
    if (_character.currentHp <= 0) {
      // Crisis: System forced shutdown
    }
  }

  // Debug/Dev tools
  void resetCharacter() {
    _character = Character();
    _isInitialized = false;
    _saveCharacter();
  }
}
