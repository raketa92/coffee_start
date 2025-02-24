import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/banner/data/models/banner.dart';
import 'package:coffee_start/features/banner/domain/entities/banner.dart';
import 'package:coffee_start/features/banner/domain/usecases/get_banners.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'banner_event.dart';
part 'banner_state.dart';
part 'banner_bloc.freezed.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> with HydratedMixin {
  final GetBannersUseCase _getBannersUseCase;
  BannerBloc(this._getBannersUseCase) : super(const _Initial()) {
    on<_GetBanners>(onLoaded);
  }

  FutureOr<void> onLoaded(_GetBanners event, Emitter<BannerState> emit) async {
    try {
      emit(const BannerState.loading());
      final dataState = await _getBannersUseCase();
      if (dataState is DataSuccess && dataState.data != null) {
        emit(BannerState.bannersLoaded(banners: dataState.data!));
      } else if (dataState is DataFailed) {
        print('Get Banners Failed:');
        emit(BannerState.error(dataState.error!.response?.data['message'] ??
            'Get Banners Failed'));
      } else {
        emit(const BannerState.error('onLoaded Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('Get Banners Error: $error\n$stackTrace');
      emit(const BannerState.error('Get Banners Error'));
    }
  }

  @override
  BannerState? fromJson(Map<String, dynamic> json) {
    if (json.containsKey('banners')) {
      return BannerState.bannersLoaded(
          banners: (json['banners'] as List)
              .map((e) => BannerModel.toEntity(e))
              .toList());
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(BannerState state) {
    try {
      return state.maybeMap(
          bannersLoaded: (state) => {
                'banners': state.banners
                    .map((e) => BannerModel.fromEntity(e).toJson())
                    .toList()
              },
          orElse: () => null);
    } catch (_) {
      return null;
    }
  }
}
