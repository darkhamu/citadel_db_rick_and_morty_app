import 'package:dio/dio.dart';
import 'package:rick_and_morty/services/error_mapper.dart';
import '../models/character_model.dart';

class PaginatedCharacters {
  final List<CharacterModel> items;
  final int page;
  final int totalPages;

  const PaginatedCharacters({
    required this.items,
    required this.page,
    required this.totalPages,
  });
  bool get hasMore => page < totalPages;
}

class ApiFailure implements Exception {
  final String message;
  final int? statusCode;
  ApiFailure(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiService {
  final Dio _dio;
  final ErrorMapper errorMapper;

  ApiService({required this.errorMapper, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://rickandmortyapi.com/api',
              connectTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 5),
            ),
          );

  Future<PaginatedCharacters> getCharacters(
    int page,
    CancelToken? cancelToken,
  ) async {
    try {
      final response = await _dio.get(
        '/character',
        queryParameters: {'page': page},
        cancelToken: cancelToken,
      );
      final results = (response.data['results'] as List)
          .map((json) => CharacterModel.fromJson(json as Map<String, dynamic>))
          .toList();
      final info = response.data['info'] as Map<String, dynamic>;
      final totalPages = (info['pages'] as num).toInt();
      return PaginatedCharacters(
        items: results,
        page: page,
        totalPages: totalPages,
      );
    } on DioException catch (e) {
      throw ApiFailure(errorMapper.map(e), statusCode: e.response?.statusCode);
    } catch (e) {
      throw ApiFailure('Unexpected error: $e');
    }
  }
}
