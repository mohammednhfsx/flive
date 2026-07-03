class NewsModel {
  const NewsModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.imageUrl,
    required this.source,
    required this.publishedAt,
    required this.category,
    this.author,
  });

  final String id;
  final String title;
  final String summary;
  final String imageUrl;
  final String source;
  final DateTime publishedAt;
  final String category;
  final String? author;
}

class SearchResultModel {
  const SearchResultModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.type,
    this.extra,
  });

  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final SearchResultType type;
  final String? extra;
}

enum SearchResultType { team, player, match, league }
