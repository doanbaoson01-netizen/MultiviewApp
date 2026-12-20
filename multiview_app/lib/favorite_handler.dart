

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:multiview_app/Database%20models/favorite.dart';
import 'package:multiview_app/dio_client.dart';
class FavoriteHandler {
  final String favorite_uri="/api/Favorites";
  final Dio _dio = DioClient().dio;

  Future<List<Favorite>> getFavorite() async{
    List<Favorite> data=[];
    try{
      final response= await _dio.get(
          favorite_uri,
      );
      if(response.statusCode!>=200 && response.statusCode! <=299) {
        final dynamic rawData = response.data;
        final List<dynamic> jsonList = switch (rawData) {
          final String s => jsonDecode(s),
          final List<dynamic> list => list,
          _ => throw FormatException(
            'Unexpected channel response type: ${rawData.runtimeType}',
          ),
        };
        data=jsonList.map((json)=>Favorite.fromJson(json)).toList();
      }
    } on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
    }
    return data;
  }

  Future<Response> addFavorite({required Favorite favorite}) async{
    late Response response;
    try{
      response= await _dio.post(
        favorite_uri,data:
          favorite.toJson()
      );
    }on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
    }
    return response;
  }

  Future<Response> updateFavorite({required int FavoriteID,required Favorite favorite}) async{
    final String uri= "$favorite_uri/$FavoriteID";
    late Response response;

    try{
      response= await _dio.put(
        uri,
        data:
          favorite.toJson()
      );
    } on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
    }
    return response;
  }


  Future<Response> deleteFavorite({required int FavoriteId}) async{
    final uri= "$favorite_uri/$FavoriteId";
    late Response response;
    try{
      response= await _dio.delete(
        uri,
      );
    }on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
    }
    return response;
  }
}