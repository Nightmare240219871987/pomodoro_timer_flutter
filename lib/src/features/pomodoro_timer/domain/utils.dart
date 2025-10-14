class Utils {
  static int getMinutesFromDouble(double time) {
    if (time < 0) {
      time = 0;
    }
    return time.floor();
  }

  static int getSecondsFromDouble(double time) {
    if (time < 0) {
      time = 0;
    }
    return ((time - time.floor()) * 60).toInt();
  }
}
