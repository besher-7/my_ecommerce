class GetNotificationsResponseModel {
  GetNotificationsResponseModel({
    required this.quotes,
    required this.total,
    required this.skip,
    required this.limit,
  });

  final List<Quote> quotes;
  final int? total;
  final int? skip;
  final int? limit;

  factory GetNotificationsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetNotificationsResponseModel(
      quotes: json["quotes"] == null
          ? []
          : List<Quote>.from(json["quotes"]!.map((x) => Quote.fromJson(x))),
      total: json["total"],
      skip: json["skip"],
      limit: json["limit"],
    );
  }
}

class Quote {
  Quote({
    required this.id,
    required this.quote,
    required this.author,
  });

  final int? id;
  final String? quote;
  final String? author;

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json["id"],
      quote: json["quote"],
      author: json["author"],
    );
  }
}
