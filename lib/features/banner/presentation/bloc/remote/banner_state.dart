part of 'banner_bloc.dart';

@freezed
class BannerState with _$BannerState {
  const factory BannerState.initial() = _Initial;
  const factory BannerState.loading() = _Loading;
  const factory BannerState.bannersLoaded(
      {required List<BannerEntity> banners}) = _BannersLoaded;
  const factory BannerState.error(String error) = _Error;
}
