// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BannerEntityImpl _$$BannerEntityImplFromJson(Map<String, dynamic> json) =>
    _$BannerEntityImpl(
      guid: json['guid'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      link: json['link'] as String,
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$BannerEntityImplToJson(_$BannerEntityImpl instance) =>
    <String, dynamic>{
      'guid': instance.guid,
      'title': instance.title,
      'imageUrl': instance.imageUrl,
      'link': instance.link,
      'isActive': instance.isActive,
    };
