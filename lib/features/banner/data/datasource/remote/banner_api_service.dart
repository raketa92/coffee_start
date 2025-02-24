import 'package:coffee_start/core/api_response/api_response.dart';
import 'package:coffee_start/features/banner/data/models/banner.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'banner_api_service.g.dart';

@RestApi()
abstract class BannerApiService {
  factory BannerApiService(Dio dio) = _BannerApiService;

  @GET('/banner')
  Future<HttpResponse<ApiResponseList<BannerModel>>> getBanners();
}
