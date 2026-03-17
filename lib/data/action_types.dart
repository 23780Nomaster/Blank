enum AttributeType {
  hp, // Health Points (Energy)
  mp, // Mana Points (Willpower)
  san, // Sanity (Mood/Mental State)
}

enum ActionCategory {
  lowCostHighGain, // Entertainment
  highWillpowerCost, // Work, Diet
  hiddenHighCost, // Forced exercise, unwanted tasks
  restorative, // Sleep, Meditation
}

class ActionEffect {
  final double hpChange;
  final double mpChange;
  final double sanChange;
  final double xpGain;

  const ActionEffect({
    this.hpChange = 0,
    this.mpChange = 0,
    this.sanChange = 0,
    this.xpGain = 0,
  });
}
