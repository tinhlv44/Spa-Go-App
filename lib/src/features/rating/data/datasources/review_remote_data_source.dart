import 'package:dio/dio.dart';
import 'package:spa_time_app/src/core/model/base_response.dart';

import '../models/rating_model.dart';

abstract class ReviewRemoteDataSource {
  Future<List<ReviewModel>> getReviews({String? serviceId});
  Future<ReviewModel> getReviewBooking({String? bookingId});
  Future<ReviewModel> createReview({
    required String serviceId,
    required String bookingId,
    required int rating,
    String? comment,
  });
  Future<ReviewModel> updateReview({
    required String reviewId,
    int? rating,
    String? comment,
  });
  Future<void> deleteReview(String reviewId);
  Future<ReviewModel> replyReview({
    required String reviewId,
    required String reply,
  });
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final Dio dio;

  ReviewRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ReviewModel>> getReviews({String? serviceId}) async {
    final response = await dio.get(
      serviceId != null ? '/review/service/$serviceId' : '/review',
    );
    final base = BaseResponse<List<ReviewModel>>.fromJson(
      response.data,
      (data) => (data as List).map((e) => ReviewModel.fromJson(e)).toList(),
    );
    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }

  @override
  Future<ReviewModel> createReview({
    required String serviceId,
    required String bookingId,
    required int rating,
    String? comment,
  }) async {
    final response = await dio.post(
      '/review',
      data: {
        'serviceId': serviceId,
        'bookingId': bookingId,
        'rating': rating,
        'comment': comment,
      },
    );
    final base = BaseResponse<ReviewModel>.fromJson(
      response.data,
      (data) => ReviewModel.fromJson(data),
    );
    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }

  @override
  Future<ReviewModel> updateReview({
    required String reviewId,
    int? rating,
    String? comment,
  }) async {
    final response = await dio.patch(
      '/review/$reviewId',
      data: {'rating': rating, 'comment': comment},
    );
    final base = BaseResponse<ReviewModel>.fromJson(
      response.data,
      (data) => ReviewModel.fromJson(data),
    );
    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }

  @override
  Future<void> deleteReview(String reviewId) async {
    final response = await dio.delete('/review/$reviewId');
    final base = BaseResponse.fromJson(response.data, (data) => data);
    if (!base.isSuccess) throw Exception(base.message);
  }

  @override
  Future<ReviewModel> replyReview({
    required String reviewId,
    required String reply,
  }) async {
    final response = await dio.patch(
      '/review/$reviewId',
      data: {'reply': reply},
    );
    final base = BaseResponse<ReviewModel>.fromJson(
      response.data,
      (data) => ReviewModel.fromJson(data),
    );
    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }

  @override
  Future<ReviewModel> getReviewBooking({String? bookingId}) async {
    final response = await dio.get(
      bookingId != null ? '/review/booking/$bookingId' : '/review',
    );
    final base = BaseResponse<ReviewModel>.fromJson(
      response.data,
      (data) => ReviewModel.fromJson(data),
    );
    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }
}
