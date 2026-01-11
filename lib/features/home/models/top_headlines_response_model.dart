// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:hive/hive.dart';

part 'top_headlines_response_model.g.dart';

class TopHeadlinesResponseModel {
  final String? status;
  final int? totalResults;
  final List<Articles>? articles;

  TopHeadlinesResponseModel({this.status, this.totalResults, this.articles});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'totalResults': totalResults,
      'articles': articles?.map((x) => x.toMap()).toList(),
    };
  }

  factory TopHeadlinesResponseModel.fromMap(Map<String, dynamic> map) {
    return TopHeadlinesResponseModel(
      status: map['status'] as String?,
      totalResults: map['totalResults'] as int?,
      articles: map['articles'] != null
          ? List<Articles>.from(
              (map['articles'] as List<dynamic>).map<Articles>(
                (x) => Articles.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }
}

@HiveType(typeId: 0)
class Articles {
  @HiveField(0)
  final Source? source;

  @HiveField(1)
  final String? author;

  @HiveField(2)
  final String? title;

  @HiveField(3)
  final String? description;

  @HiveField(4)
  final String? url;

  @HiveField(5)
  final String? urlToImage;

  @HiveField(6)
  final String? publishedAt;

  @HiveField(7)
  final String? content;

  Articles({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source': source?.toMap(),
      'author': author,
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'content': content,
    };
  }

  factory Articles.fromMap(Map<String, dynamic> map) {
    return Articles(
      source: map['source'] != null
          ? Source.fromMap(map['source'] as Map<String, dynamic>)
          : null,
      author: map['author'] != null ? map['author'] as String : null,
      title: map['title'] != null ? map['title'] as String : null,
      description: map['description'] != null
          ? map['description'] as String
          : null,
      url: map['url'] != null ? map['url'] as String : null,
      urlToImage: map['urlToImage'] != null
          ? map['urlToImage'] as String
          : null,
      publishedAt: map['publishedAt'] != null
          ? map['publishedAt'] as String
          : null,
      content: map['content'] != null ? map['content'] as String : null,
    );
  }
}

@HiveType(typeId: 1)
class Source {
  @HiveField(0)
  final String? id;

  @HiveField(1)
  final String? name;

  Source({this.id, this.name});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'name': name};
  }

  factory Source.fromMap(Map<String, dynamic> map) {
    return Source(
      id: map['id'] != null ? map['id'] as String : null,
      name: map['name'] != null ? map['name'] as String : null,
    );
  }
}
