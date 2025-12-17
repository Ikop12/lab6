class Launch {
  final int flightNumber;
  final String name;
  final DateTime dateUtc;
  final LaunchLinks links;
  final bool? success;
  final String? details;
  final String? rocketId;

  Launch({
    required this.flightNumber,
    required this.name,
    required this.dateUtc,
    required this.links,
    this.success,
    this.details,
    this.rocketId,
  });

  factory Launch.fromJson(Map<String, dynamic> json) {
    return Launch(
      flightNumber: json['flight_number'] as int,
      name: json['name'] as String,
      dateUtc: DateTime.parse(json['date_utc'] as String),
      links: LaunchLinks.fromJson(json['links'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      details: json['details'] as String?,
      rocketId: json['rocket'] as String?,
    );
  }
}

class LaunchLinks {
  final LaunchFlickr flickr;
  final String? webcast;
  final String? article;
  final String? wikipedia;

  LaunchLinks({
    required this.flickr,
    this.webcast,
    this.article,
    this.wikipedia,
  });

  factory LaunchLinks.fromJson(Map<String, dynamic> json) {
    return LaunchLinks(
      flickr: LaunchFlickr.fromJson(
          (json['flickr'] ?? <dynamic, dynamic>{}) as Map<String, dynamic>),
      webcast: json['webcast'] as String?,
      article: json['article'] as String?,
      wikipedia: json['wikipedia'] as String?,
    );
  }
}

class LaunchFlickr {
  final List<String> small;
  final List<String> original;

  LaunchFlickr({
    required this.small,
    required this.original,
  });

  factory LaunchFlickr.fromJson(Map<String, dynamic> json) {
    final smallList = json['small'] as List?;
    final originalList = json['original'] as List?;

    return LaunchFlickr(
      small: smallList?.cast<String>().toList() ?? [],
      original: originalList?.cast<String>().toList() ?? [],
    );
  }
}
