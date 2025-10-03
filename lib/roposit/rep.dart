import 'package:dio/dio.dart';
import 'package:jokesapp/roposit/joke.dart';

Future<Joke> fetchJoke(String category) async {
  final String url = 'https://v2.jokeapi.dev/joke/$category?type=single';
  final Dio dio = Dio();

  try {
    final Response response = await dio.get(url);
    if (response.statusCode == 200) {
      return Joke.fromJson(response.data);
    } else {
      throw Exception('Не удалось загрузить шутку');
    }
  } catch (e) {
    throw Exception('Не удалось загрузить шутку: $e');
  }
}