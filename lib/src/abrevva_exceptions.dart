/// Base exception for failures reported by the Abrevva plugin.
sealed class AbrevvaException implements Exception {
  /// Creates an exception with a human-readable description.
  const AbrevvaException(this.message);

  /// Explains the failure for logging or display.
  final String message;

  @override
  String toString() => 'AbrevvaException: $message';
}

/// Reports an error returned by the native platform or a missing plugin method.
/// Retains native diagnostics and the original cause when one is available.
class AbrevvaPlatformException extends AbrevvaException {
  /// Creates an exception retaining the native code, message, and details.
  const AbrevvaPlatformException({
    required this.method,
    required this.code,
    required String message,
    this.details,
    this.cause,
    this.stackTrace,
  }) : super(message);

  /// Names the method-channel operation that failed.
  final String method;

  /// Retains the error code returned by the platform.
  final String code;

  /// Retains optional error details returned by the platform.
  final Object? details;

  /// Retains the original framework error when the platform call failed.
  final Object? cause;

  /// Retains the original stack trace when the platform call failed.
  final StackTrace? stackTrace;
}

/// Reports a missing or malformed value in a native platform response.
class AbrevvaInvalidResponseException extends AbrevvaException {
  /// Creates an exception describing an invalid response to [method].
  const AbrevvaInvalidResponseException({
    required this.method,
    required String message,
  }) : super(message);

  /// Names the method-channel operation that returned an invalid response.
  final String method;
}
