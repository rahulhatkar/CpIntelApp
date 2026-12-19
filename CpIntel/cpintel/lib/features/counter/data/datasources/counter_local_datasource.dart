abstract interface class CounterLocalDataSource {
  int increment();
  int decrement();
  int reset();
}

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  int _value = 0;

  @override
  int increment() => ++_value;

  @override
  int decrement() => --_value;

  @override
  int reset() => _value = 0;
}
