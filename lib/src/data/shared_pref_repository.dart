abstract class SharedPrefRepository {
  Future<void> initialize();
  bool readDarkMode();
  void writeDarkMode(bool value);
}
