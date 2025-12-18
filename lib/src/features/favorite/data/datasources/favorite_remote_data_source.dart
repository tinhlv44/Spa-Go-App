import 'package:dio/dio.dart';
import '../models/favorite_model.dart';
import '../../domain/entities/favorite.dart';
import 'package:spa_time_app/src/core/model/base_response.dart';

abstract class FavoriteRemoteDataSource {
  Future<List<Favorite>> getFavorites();
  Future<bool> addFavorite(String serviceId);
  Future<void> removeFavorite(String serviceId);
}

class FavoriteRemoteDataSourceImpl implements FavoriteRemoteDataSource {
  final Dio dio;

  FavoriteRemoteDataSourceImpl(this.dio);

  @override
  Future<List<Favorite>> getFavorites() async {
    final response = await dio.get("/favorite");
    final base = BaseResponse<List<FavoriteModel>>.fromJson(
      response.data,
      (data) => (data as List).map((e) => FavoriteModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }

  //TODO neu rảnh??
  @override
  Future<bool> addFavorite(String serviceId) async {
    final response = await dio.post(
      "/favorite",
      data: {"serviceId": serviceId},
    );

    final base = BaseResponse<FavoriteModel>.fromJson(
      response.data,
      (data) => FavoriteModel.fromJson(data),
    );

    if (!base.isSuccess) throw Exception(base.message);
    return true;
  }

  @override
  Future<void> removeFavorite(String serviceId) async {
    final response = await dio.delete("/favorite/$serviceId");

    final base = BaseResponse.fromJson(response.data, (data) => data);
    if (!base.isSuccess) throw Exception(base.message);
  }
}
