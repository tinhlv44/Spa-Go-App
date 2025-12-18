import 'package:dio/dio.dart';
import 'package:spa_time_app/src/features/booking/data/models/create_booking_request.dart';
import '../../../../core/model/base_response.dart';
import '../models/booking_model.dart';

abstract class BookingRemoteDataSource {
  Future<BookingModel> createBooking(CreateBookingRequest bookingreq);
  Future<List<BookingModel>> getBookingByUser();
  Future<void> cancelBooking(String bookingId);
  Future<String> createVnPay({
    required String bookingId,
    required double amount,
  });

  Future<bool> verifyPayment(String bookingId);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final Dio dio;

  BookingRemoteDataSourceImpl(this.dio);

  @override
  Future<BookingModel> createBooking(bookingreq) async {
    final response = await dio.post("/booking", data: bookingreq.toJson());
    final base = BaseResponse<BookingModel>.fromJson(
      response.data,
      (data) => BookingModel.fromJson(data),
    );

    if (!base.isSuccess) {
      throw Exception(base.message);
    }

    return base.data!;
  }

  @override
  Future<List<BookingModel>> getBookingByUser() async {
    final response = await dio.get("/booking");
    final base = BaseResponse<List<BookingModel>>.fromJson(
      response.data,
      (data) => (data as List).map((e) => BookingModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess) {
      throw Exception(base.message);
    }

    return base.data!;
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    final response = await dio.patch("/booking/$bookingId/cancel");
    final base = BaseResponse<void>.fromJson(response.data, (_) => true);

    if (!base.isSuccess) {
      throw Exception(base.message);
    }
  }

  // @override
  // Future<String> createPayment(String bookingId) async {
  //   final response = await dio.patch("/booking/gg");
  //   final base = BaseResponse<String>.fromJson(
  //     response.data,
  //     (data) => data as String,
  //   );

  //   if (!base.isSuccess) {
  //     throw Exception(base.message);
  //   }
  //   return base.data!;
  // }

  @override
  Future<String> createVnPay({
    required String bookingId,
    required double amount,
  }) async {
    final response = await dio.post(
      "/payment/vnpay/create",
      data: {'bookingId': bookingId, 'amount': amount},
    );

    // bọc dữ liệu lại cho khớp BaseResponse
    final base = BaseResponse<String>.fromJson({
      'statusCode': response.statusCode,
      'EC': 0,
      'message': 'success',
      'data': response.data,
    }, (data) => data['paymentUrl'] as String);

    return base.data!;
  }

  @override
  Future<bool> verifyPayment(String bookingId) async {
    final response = await dio.get("/payment/$bookingId/status");
    final base = BaseResponse<bool>.fromJson(
      response.data,
      (data) => data['paid'] == true,
    );

    if (!base.isSuccess) {
      throw Exception(base.message);
    }
    return base.data!;
  }
}
