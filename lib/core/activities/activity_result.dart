class ActivityResult {
  final int score;
  final double accuracy;
  final double averageReactionTime;
  final double rtConsistency;
  final double adjustedRtCv;

  const ActivityResult({
    required this.score,
    required this.accuracy,
    required this.averageReactionTime,
    required this.rtConsistency,
    required this.adjustedRtCv,
  });
}
