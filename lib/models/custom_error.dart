class CustomError {
  final String error;

  const CustomError({
    this.error = '',
  });

  @override
  String toString() {
    return 'Custom Error {error: $error}';
  }

  @override
  List<Object> get props => [error];


}