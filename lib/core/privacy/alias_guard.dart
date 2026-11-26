/// Privacy helper that keeps sensitive habit names off the UI.
class AliasGuard {
  AliasGuard._();

  static const List<String> neutralPresets = [
    'North Star',
    'Focus Path',
    'Iron Will',
    'Still Waters',
  ];

  static const List<String> _sensitiveTerms = [
    'porn',
    'masturbat',
    'xxx',
    'sex',
    'fap',
    'nsfw',
    'adult',
  ];

  /// Returns true if the input contains an explicit term that could compromise privacy.
  static bool containsSensitiveTerm(String input) {
    final lower = input.trim().toLowerCase();
    if (lower.isEmpty) return false;
    return _sensitiveTerms.any(lower.contains);
  }
}
