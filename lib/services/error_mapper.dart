import 'package:dio/dio.dart';
import 'package:rick_and_morty/generated/l10n.dart';

class ErrorMapper {
  final S l10n;

  ErrorMapper(this.l10n);

  String map(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return l10n.timeout_error;
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        if (code == 404) {
          return l10n.not_found_error;
        }
        return l10n.server_error('$code');
      case DioExceptionType.cancel:
        return l10n.cancel_error;
      case DioExceptionType.connectionError:
        return l10n.no_internet_error;
      default:
        return l10n.unknown_error;
    }
  }
}
