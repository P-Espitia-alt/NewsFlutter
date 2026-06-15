import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:news_flutter/src/models/category_model.dart';
import 'package:news_flutter/src/models/news_models.dart';
import 'package:http/http.dart' as http;

final _URL_NEWS = 'https://newsapi.org/v2';
final _APIKEY = '2f41fc1953ec43458411e22669f19b69';

class NewsService with ChangeNotifier {
  // contiene los encabezados
  List<Article> headlines = [];

  List<Category> categories = [
    Category(FontAwesomeIcons.building, 'business'),
    Category(FontAwesomeIcons.tv, 'entertainment'),
    Category(FontAwesomeIcons.genderless, 'general'),
    Category(FontAwesomeIcons.heart, 'health'),
    Category(FontAwesomeIcons.flask, 'science'),
    Category(FontAwesomeIcons.baseball, 'sports'),
    Category(FontAwesomeIcons.cloud, 'technology')
  ];

  NewsService() {
    // se establece NewService para que esté de forma global en toda la app
    // se llama desde main
    this.getTopHeadLines();
  }

  getTopHeadLines() async {
    print('Cargando headlines...');

    final url = '$_URL_NEWS/top-headlines?q=tech&apiKey=$_APIKEY';
    final resp = await http.get(Uri.parse(url));
    print(resp.body);
    final newsResponse = newsResponseFromJson(resp.body);

    this.headlines.addAll(newsResponse.articles);

    notifyListeners(); // notifica a los listeners
  }
}
