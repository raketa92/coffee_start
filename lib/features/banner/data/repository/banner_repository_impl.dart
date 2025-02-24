import 'dart:io';

import 'package:coffee_start/core/api_service/api_service.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/banner/data/datasource/remote/banner_api_service.dart';
import 'package:coffee_start/features/banner/data/models/banner.dart';
import 'package:coffee_start/features/banner/domain/entities/banner.dart';
import 'package:coffee_start/features/banner/domain/repository/banner_repository.dart';
import 'package:dio/dio.dart';

class BannerRepositoryImpl implements BannerRepository {
  final BannerApiService _bannerApiService;
  BannerRepositoryImpl()
      : _bannerApiService = ApiServiceFactory.bannerApiService;

  @override
  Future<DataState<List<BannerEntity>>> getBanners() async {
    try {
      // final httpResponse = await _bannerApiService.getBanners();
      // if (httpResponse.response.statusCode == HttpStatus.ok) {
      //   final List<BannerEntity> bannerListResponse = httpResponse.data.result
      //       .map<BannerEntity>((e) => BannerModel.toEntity(e))
      //       .toList();
      final List<BannerEntity> bannerListResponse = [
        const BannerEntity(
            guid: '1',
            title: 'title1',
            imageUrl: 'banner1.jpg',
            link: 'link1',
            isActive: true),
        const BannerEntity(
            guid: '2',
            title: 'title2',
            imageUrl: 'banner2.jpg',
            link: 'link2',
            isActive: true),
        const BannerEntity(
            guid: '3',
            title: 'title3',
            imageUrl: 'banner3.webp',
            link: 'link1',
            isActive: true)
      ];
      return DataSuccess(bannerListResponse);
      // } else {
      //   return DataFailed(DioException(
      //       error: httpResponse.response.statusMessage,
      //       response: httpResponse.response,
      //       type: DioExceptionType.badResponse,
      //       requestOptions: httpResponse.response.requestOptions));
      // }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
