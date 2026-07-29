
class NowPlayingModelResults {

  bool? adult;
  String? backdropPath;
  List<int?>? genreIds;
  int? id;
  String? title;
  String? originalLanguage;
  String? originalTitle;
  String? overview;
  double? popularity;
  String? posterPath;
  String? releaseDate;
  bool? softcore;
  bool? video;
  double? voteAverage;
  int? voteCount;

  NowPlayingModelResults({
    this.adult,
    this.backdropPath,
    this.genreIds,
    this.id,
    this.title,
    this.originalLanguage,
    this.originalTitle,
    this.overview,
    this.popularity,
    this.posterPath,
    this.releaseDate,
    this.softcore,
    this.video,
    this.voteAverage,
    this.voteCount,
  });
  NowPlayingModelResults.fromJson(Map<String, dynamic> json) {
    adult = json['adult'];
    backdropPath = json['backdrop_path']?.toString();
  if (json['genre_ids'] != null) {
  final v = json['genre_ids'];
  final arr0 = <int>[];
  v.forEach((v) {
  arr0.add(v.toInt());
  });
    genreIds = arr0;
    }
    id = json['id']?.toInt();
    title = json['title']?.toString();
    originalLanguage = json['original_language']?.toString();
    originalTitle = json['original_title']?.toString();
    overview = json['overview']?.toString();
    popularity = json['popularity']?.toDouble();
    posterPath = json['poster_path']?.toString();
    releaseDate = json['release_date']?.toString();
    softcore = json['softcore'];
    video = json['video'];
    voteAverage = json['vote_average']?.toDouble();
    voteCount = json['vote_count']?.toInt();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['adult'] = adult;
    data['backdrop_path'] = backdropPath;
    if (genreIds != null) {
      final v = genreIds;
      final arr0 = [];
  v!.forEach((v) {
  arr0.add(v);
  });
      data['genre_ids'] = arr0;
    }
    data['id'] = id;
    data['title'] = title;
    data['original_language'] = originalLanguage;
    data['original_title'] = originalTitle;
    data['overview'] = overview;
    data['popularity'] = popularity;
    data['poster_path'] = posterPath;
    data['release_date'] = releaseDate;
    data['softcore'] = softcore;
    data['video'] = video;
    data['vote_average'] = voteAverage;
    data['vote_count'] = voteCount;
    return data;
  }
}

class NowPlayingModelDates {
  String? maximum;
  String? minimum;

  NowPlayingModelDates({
    this.maximum,
    this.minimum,
  });
  NowPlayingModelDates.fromJson(Map<String, dynamic> json) {
    maximum = json['maximum']?.toString();
    minimum = json['minimum']?.toString();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['maximum'] = maximum;
    data['minimum'] = minimum;
    return data;
  }
}

class NowPlayingModel {

  NowPlayingModelDates? dates;
  int? page;
  List<NowPlayingModelResults?>? results;
  int? totalPages;
  int? totalResults;

  NowPlayingModel({
    this.dates,
    this.page,
    this.results,
    this.totalPages,
    this.totalResults,
  });
  NowPlayingModel.fromJson(Map<String, dynamic> json) {
    dates = (json['dates'] != null) ? NowPlayingModelDates.fromJson(json['dates']) : null;
    page = json['page']?.toInt();
  if (json['results'] != null) {
  final v = json['results'];
  final arr0 = <NowPlayingModelResults>[];
  v.forEach((v) {
  arr0.add(NowPlayingModelResults.fromJson(v));
  });
    results = arr0;
    }
    totalPages = json['total_pages']?.toInt();
    totalResults = json['total_results']?.toInt();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (dates != null) {
      data['dates'] = dates!.toJson();
    }
    data['page'] = page;
    if (results != null) {
      final v = results;
      final arr0 = [];
  v!.forEach((v) {
  arr0.add(v!.toJson());
  });
      data['results'] = arr0;
    }
    data['total_pages'] = totalPages;
    data['total_results'] = totalResults;
    return data;
  }
}
