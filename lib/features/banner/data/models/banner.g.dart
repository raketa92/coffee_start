// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BannerModelImpl _$$BannerModelImplFromJson(Map<String, dynamic> json) =>
    _$BannerModelImpl(
      guid: json['guid'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      link: json['link'] as String,
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$BannerModelImplToJson(_$BannerModelImpl instance) =>
    <String, dynamic>{
      'guid': instance.guid,
      'title': instance.title,
      'imageUrl': instance.imageUrl,
      'link': instance.link,
      'isActive': instance.isActive,
    };
