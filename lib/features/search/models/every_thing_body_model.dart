class EveryThingBodyModel {
  EveryThingBodyModel({
    required this.q,
    this.page = 1,
    this.pageSize = 15,
    this.searchIn = "title",
  });

  factory EveryThingBodyModel.fromMap(Map<String, dynamic> map) {
    return EveryThingBodyModel(
      q: map['q'] as String,
      page: map['page'] as int,
      pageSize: map['pageSize'] as int,
      searchIn: map['searchIn'] as String,
    );
  }
  final String q;
  final int page;
  final int pageSize;
  final String searchIn;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'q': q,
      'page': page,
      'pageSize': pageSize,
      'searchIn': searchIn,
    };
  }
}
