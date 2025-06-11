typedef Result<T, E> = (T?, E?);

Result<T, E> success<T, E>(T? value) => (value, null);

Result<T, E> error<T, E>(E err) => (null, err);

Result<T, E> successEmpty<T, E>() => (null, null);

U keep<U>(U value) => value;

extension ResultUtil<T, E> on (T?, E?) {
  void when({
    required void Function(T?) onSuccess,
    required void Function(E?) onError,
  }) {
    if ($2 != null) {
      return onError($2);
    } else {
      return onSuccess($1);
    }
  }

  Result<U, V> map<U, V>({U? Function(T)? onSuccess, V? Function(E)? onError}) {
    return (
      $1 != null && onSuccess != null ? onSuccess($1 as T) : $1 as U?,
      $2 != null && onError != null ? onError($2 as E) : $2 as V?,
    );
  }
}
