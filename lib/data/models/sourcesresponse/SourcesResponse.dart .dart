import 'source.dart';

class SourcesResponse {
  String? status;
  List<Source>? sources;

  SourcesResponse({this.status, this.sources});

  factory SourcesResponse.fromJson(Map<String, dynamic> json) {
    return SourcesResponse(
      status: json['status'],
      sources: json['sources'] != null
           ? (json['sources'] as List)
          .map((v) => Source.fromJson(v))
          .toList()
          : [],
    );
  }
}
