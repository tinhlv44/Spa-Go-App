class BaseResponse<T> {
  final int statusCode;
  final int EC;
  final String message;
  final T? data;
  final dynamic error;

  BaseResponse({
    required this.statusCode,
    required this.EC,
    required this.message,
    this.data,
    this.error,
  });

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return BaseResponse<T>(
      statusCode: json['statusCode'] ?? 0,
      EC: json['EC'] ?? 1,
      message: json['message'] ?? '',
      data: fromJsonT != null && json['data'] != null
          ? fromJsonT(json['data'])
          : json['data'],
      error: json['error'],
    );
  }

  bool get isSuccess => EC == 0;
}
