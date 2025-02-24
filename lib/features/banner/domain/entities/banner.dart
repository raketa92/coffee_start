import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner.freezed.dart';
part 'banner.g.dart';

@freezed
class BannerEntity with _$BannerEntity {
  const factory BannerEntity({
    required String guid,
    required String title,
    required String imageUrl,
    required String link,
    required bool isActive,
  }) = _BannerEntity;

  factory BannerEntity.fromJson(Map<String, dynamic> json) =>
      _$BannerEntityFromJson(json);
}
