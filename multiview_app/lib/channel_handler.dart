


import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:multiview_app/Database%20models/channel.dart';
import 'package:multiview_app/dio_client.dart';

class ChannelHandler {
  final String channel_uri="/api/Channels";
  final Dio _dio = DioClient().dio;
  Future<List<Channel>> getChannelData() async{
    List<Channel> data=[];
    try{
      final response= await _dio.get(channel_uri);
      if(response.statusCode! >=200 && response.statusCode! <=299){
        final dynamic rawData = response.data;
        final List<dynamic> jsonList = switch (rawData) {
          final String s => jsonDecode(s),
          final List<dynamic> list => list,
          _ => throw FormatException(
            'Unexpected channel response type: ${rawData.runtimeType}',
          ),
        };
        data=jsonList.map((json)=>Channel.fromJson(json)).toList();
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

  Future<Response> addChannel({required Channel channel}) async{
    late Response response;
    try{
      response= await _dio.post(
        channel_uri,data: {
          channel.toJson()
      });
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

  Future<Response> updateChannel({required int ChannelID,required Channel channel}) async{
    final String uri_path= "$channel_uri/$ChannelID";
    late Response response;

    try{
      response= await _dio.put(
        uri_path,data: {
          channel.toJson()
      });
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


  Future<Response> deleteChannel({required int ChannelId}) async{
    final String uri= "$channel_uri/$ChannelId";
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