class Timer {
  int time;
  bool isRunning = false;
  int elapsedTime = 0;
  DateTime? startTime;
  void Function()? onFinished;
  void Function()? onCancel;
  Timer({required this.time, this.onFinished, this.onCancel});

  Stream<double> setTimer(int time) async* {
    this.time = time;
    elapsedTime = 0;
    isRunning = false;
    yield time.toDouble();
  }

  Stream<double> startTimer() async* {
    startTime = DateTime.now();
    isRunning = true;
    int maxTime = time * 60000;
    while (elapsedTime < maxTime && isRunning) {
      await Future.delayed(Duration(milliseconds: 100));
      elapsedTime = DateTime.now().difference(startTime!).inMilliseconds;
      double availableTime = (maxTime - elapsedTime) / 60000;
      yield availableTime;
      if (!isRunning) {
        yield time.toDouble();
        return;
      }
    }
    yield time.toDouble();
    isRunning = false;
    if (onFinished != null) {
      onFinished!();
    }
  }

  void stopTimer() {
    elapsedTime = 0;
    isRunning = false;
    if (onCancel != null) {
      onCancel!();
    }
  }
}
