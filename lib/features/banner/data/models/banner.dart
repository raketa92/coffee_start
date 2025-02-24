import 'package:coffee_start/features/banner/domain/entities/banner.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner.freezed.dart';
part 'banner.g.dart';

@freezed
class BannerModel with _$BannerModel {
  const factory BannerModel({
    required String guid,
    required String title,
    required String imageUrl,
    required String link,
    required bool isActive,
  }) = _BannerModel;

  factory BannerModel.fromJson(Map<String, dynamic> json) =>
      _$BannerModelFromJson(json);

  static BannerModel fromEntity(BannerEntity entity) {
    return BannerModel(
      guid: entity.guid,
      title: entity.title,
      imageUrl: entity.imageUrl,
      link: entity.link,
      isActive: entity.isActive,
    );
  }

  static BannerEntity toEntity(BannerModel model) {
    return BannerEntity(
      guid: model.guid,
      title: model.title,
      imageUrl: model.imageUrl,
      link: model.link,
      isActive: model.isActive,
    );
  }
}
