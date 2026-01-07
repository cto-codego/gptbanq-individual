class LanguageModel {
  int? status;
  String? message;
  String? page = '';

  LanguageModel({this.status, this.message, this.page});

  factory LanguageModel.fromJson(Map<String, dynamic> json) {
    return LanguageModel(
      status: json['status'] ?? 222,
      message: json['message'] ?? '',
      page: json['page'] ?? '',
    );
  }
}
