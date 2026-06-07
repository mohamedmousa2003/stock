// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserDataResponse _$GetUserDataResponseFromJson(Map<String, dynamic> json) =>
    GetUserDataResponse(
      message: json['message'] as String?,
      user: json['user'] == null
          ? null
          : UserResponse.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetUserDataResponseToJson(
  GetUserDataResponse instance,
) => <String, dynamic>{'message': instance.message, 'user': instance.user};
