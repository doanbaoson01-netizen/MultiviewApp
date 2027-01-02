


import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:multiview_app/Database%20models/channel.dart';
import 'package:multiview_app/Receiver%20models/channel_data.dart';
import 'package:multiview_app/Receiver%20models/stream_data.dart';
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

  Future<Response<dynamic>> addChannel({required Channel channel,required ChannelData channel_data}) async{
    try{
      return await _dio.post<dynamic>(
        channel_uri,data:
          channel.toJson(channel_data)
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
      rethrow;
    }
  }

  Future<Response<dynamic>> updateChannel({required int ChannelID,required Channel channel,required ChannelData channel_data}) async{
    final String uri_path= "$channel_uri/$ChannelID";
    try{
      return await _dio.put<dynamic>(
        uri_path,data:
          channel.toJson(channel_data)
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
      rethrow;
    }
  }


  Future<Response<dynamic>> deleteChannel({required int ChannelId}) async{
    final String uri= "$channel_uri/$ChannelId";
    try{
      return await _dio.delete<dynamic>(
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
      rethrow;
    }
  }

  Future<List<StreamData>> getUpcomingStreams() async {
    final String path = "$channel_uri/upcoming";
    List<StreamData> data = [];
    try {
      final response = await _dio.get(path);
      if(response.statusCode! >= 200 && response.statusCode! <= 299) {
        final dynamic rawData = response.data;
        final List<dynamic> jsonList = switch(rawData) {
          final String s => jsonDecode(s),
          final List<dynamic> list => list,
          _ => throw FormatException(
            'Unexpected channel response type: ${rawData.runtimeType}',
          ),
        };
        data = jsonList.map((json) => StreamData.fromJson(json)).toList();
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
      rethrow;
    }
    return data;
  }
}
