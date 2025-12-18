import 'package:dio/dio.dart';

import '../../../../core/model/base_response.dart';
import '../models/service_model.dart';

abstract class ServiceRemoteDataSource {
  Future<List<ServiceModel>> getAllServices();
  Future<List<ServiceModel>> getAllBannerServices();
  Future<List<ServiceModel>> getServicesByCategory(String id);
  Future<ServiceModel> getServiceById(String id);
  Future<List<ServiceModel>> getRecommend(String id);

  Future<List<ServiceModel>> searchServices(String query);
  Future<List<ServiceModel>> recommendServices(String query);
}

class ServiceRemoteDataSourceImpl implements ServiceRemoteDataSource {
  final Dio dio;

  ServiceRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ServiceModel>> getAllServices() async {
    final response = await dio.get('/services');
    final base = BaseResponse<List<ServiceModel>>.fromJson(
      response.data,
      (json) => (json as List).map((e) => ServiceModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess || base.data == null) {
      throw Exception(base.message);
    }
    return base.data!;
  }

  @override
  Future<List<ServiceModel>> getAllBannerServices() async {
    final response = await dio.get('/services/banner');
    final base = BaseResponse<List<ServiceModel>>.fromJson(
      response.data,
      (json) => (json as List).map((e) => ServiceModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess || base.data == null) {
      throw Exception(base.message);
    }
    return base.data!;
  }

  @override
  Future<ServiceModel> getServiceById(String id) async {
    final response = await dio.get('/services/$id');
    print(response);
    final base = BaseResponse<ServiceModel>.fromJson(
      response.data,
      (json) => ServiceModel.fromJson(json),
    );

    if (!base.isSuccess || base.data == null) {
      throw Exception(base.message);
    }
    return base.data!;
  }

  @override
  Future<List<ServiceModel>> getServicesByCategory(String id) async {
    final response = await dio.get(
      '/services',
      queryParameters: {'category': id},
    );
    final base = BaseResponse<List<ServiceModel>>.fromJson(
      response.data,
      (json) => (json as List).map((e) => ServiceModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess || base.data == null) {
      throw Exception(base.message);
    }
    return base.data!;
  }

  @override
  Future<List<ServiceModel>> getRecommend(String id) async {
    final response = await dio.get('/$id/recommend');
    final base = BaseResponse<List<ServiceModel>>.fromJson(
      response.data,
      (json) => (json as List).map((e) => ServiceModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess || base.data == null) {
      throw Exception(base.message);
    }
    return base.data!;
  }

  @override
  Future<List<ServiceModel>> searchServices(String query) async {
    final response = await dio.get(
      '/services/searchg',
      queryParameters: {'query': query},
    );

    final base = BaseResponse<List<ServiceModel>>.fromJson(
      response.data,
      (data) => (data as List).map((e) => ServiceModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }

  @override
  Future<List<ServiceModel>> recommendServices(String query) async {
    final response = await dio.get(
      '/services/recommend',
      queryParameters: {'query': query, 'threshold': 0.8},
    );

    final base = BaseResponse<List<ServiceModel>>.fromJson(
      response.data,
      (data) => (data as List).map((e) => ServiceModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess) throw Exception(base.message);
    return base.data!;
  }
}
