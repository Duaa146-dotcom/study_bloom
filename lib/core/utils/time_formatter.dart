/// Formatting helpers for study timer durations and Arabic-friendly labels.
abstract final class TimeFormatter {
  /// Formats [totalSeconds] as `MM:SS` (e.g., `25:00`).
  static String formatMinutesSeconds(int totalSeconds) {
    final safeSeconds = totalSeconds < 0 ? 0 : totalSeconds;
    final minutes = safeSeconds ~/ 60;
    final seconds = safeSeconds % 60;
    final minStr = minutes.toString().padLeft(2, '0');
    final secStr = seconds.toString().padLeft(2, '0');
    return '$minStr:$secStr';
  }

  /// Formats [minutes] as a friendly Arabic duration label.
  static String formatArabicMinutes(int minutes) {
    if (minutes <= 1) return 'دقيقة واحدة';
    if (minutes == 2) return 'دقيقتان';
    if (minutes <= 10) return '$minutes دقائق';
    return '$minutes دقيقة';
  }
}
