class SearchBody {
  final String q;
  final String searchIn;
  final int? page;
  final int? pageSize;

  SearchBody({
    required this.q,
    this.page = 1,
    this.pageSize = 20,
    this.searchIn = "title",
  });

  Map<String, dynamic> toMap() {
    return {'q': q, 'searchIn': searchIn, 'page': page, 'pageSize': pageSize};
  }

  factory SearchBody.fromMap(Map<String, dynamic> map) {
    return SearchBody(
      q: map['q'] ?? '',
      searchIn: map['searchIn'] ?? '',
      page: map['page']?.toInt() ?? 1,
      pageSize: map['pageSize']?.toInt() ?? 15,
    );
  }
}
