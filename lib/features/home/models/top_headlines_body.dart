class TopHeadlinesBody {
  final String country;
  final String? category;
  final String? source;
  final String? q; //keyword that i use it for search
  final int? pageSize;
  final int? page;

  const TopHeadlinesBody({
    this.country = "us",
    this.category,
    this.source,
    this.q,
    this.pageSize,
    this.page,
  });
  factory TopHeadlinesBody.fromMap(Map<String, dynamic> map) {
    return TopHeadlinesBody(
      country: map['country'] ?? 'us',
      category: map['category'],
      source: map['source'],
      q: map['q'],
      pageSize: map['pageSize'],
      page: map['page'],
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'country': country,
      'category': category,
      'source': source,
      'q': q,
      'pageSize': pageSize,
      'page': page,
    };
  }
}
