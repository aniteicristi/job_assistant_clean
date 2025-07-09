extension CastAs<T> on T {
  U? as<U extends T>() {
    if (this is U) {
      return this as U;
    } else {
      return null;
    }
  }
}
