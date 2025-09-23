import 'package:http/http.dart' as http;

String httpErrorHandler(http.Response response) {
  final statusCode = response.statusCode;
  final reasoPhrase = response.reasonPhrase;

  final String errorMessage = "Request failed\nStatus Code : $statusCode\nReason : $reasoPhrase";

  return errorMessage;
}