


import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:multiview_app/Receiver%20models/channel_data.dart';
import 'package:multiview_app/Receiver%20models/video_data.dart';

class YoutubeHandler {
  final baseUrl= 'youtube.googleapis.com';
 late final Dio _dio=Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'content-type':'application/json'},
  ));
  String _nextPageToken = '';
  Map<String, String> _playlistToken = {};
Future<ChannelData> fetchChannel({required String channelId}) async {
  final ChannelData data;
  Map<String, dynamic> parameters = {
    'part': 'snippet, contentDetails, statistics',
    'id': channelId,
    'key': '',
  };
  Uri uri = Uri.https(
    baseUrl,
    '/youtube/v3/channels',
    parameters,
  );
  try {
    final response= await _dio.get<dynamic>(uri.toString());
    if (response.statusCode == 200 && response.data != null) {
      final Map<String, dynamic> jsonMap = response.data is String
          ? jsonDecode(response.data as String) as Map<String, dynamic>
          : Map<String, dynamic>.from(response.data as Map);

      final List<dynamic> items = (jsonMap['items'] as List<dynamic>?) ?? const [];
      final Map<String, dynamic> channelJson =
      Map<String, dynamic>.from(items.first as Map);
      data=ChannelData.fromJson(channelJson);
      data.videos= await fetchVideosPlaylist(PlaylistId: data.uploadPlaylistId);
      return data;
    }
    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      message: 'Unexpected status code: ${response.statusCode}',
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


  Future<List<Video>> fetchVideosPlaylist({required String PlaylistId}) async {
    Map<String, dynamic> parameters = {
      'part': 'snippet, statistics',
      'playlistId': PlaylistId,
      'maxResults': '8',
      if (_playlistToken.isNotEmpty) 'pageToken': _playlistToken,
      'key': '',
    };
    Uri uri = Uri.https(
      baseUrl,
      '/youtube/v3/playlistItems',
      parameters,
    );
    List<Video> data=[];
  try{
    final response= await _dio.get<dynamic>(uri.toString());
    if(response.statusCode!>=200 && response.statusCode! <=299){
      var Data = response.data;
      _nextPageToken = jsonDecode(response.data['nextPageToken'] as String)?? '';
      List<dynamic> videos=Data['items'];
      final nextToken = Data['nextPageToken'] as String?;
      if (nextToken != null && nextToken.isNotEmpty) {
        _playlistToken[PlaylistId] = nextToken;
      } else {
        _playlistToken.remove(PlaylistId);
      }
      data=videos.map((json)=>Video.fromJson(json['snippet'] as Map<String,dynamic>)).toList();
    }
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
  return data;
}

  Future<List<Video>> fetchVideos() async {
    Map<String, dynamic> parameters = {
      'part': 'snippet, statistics',
      'chart': 'mostPopular',
      'maxResults': '8',
      if (_nextPageToken.isNotEmpty) 'pageToken': _nextPageToken,
      'key': '',
    };
    Uri uri = Uri.https(
      baseUrl,
      '/youtube/v3/videos',
      parameters,
    );
    List<Video> data=[];
    try{
      final response= await _dio.get<dynamic>(uri.toString());
      if(response.statusCode!>=200 && response.statusCode! <=299){
        var Data = response.data;
        _nextPageToken = (Data['nextPageToken'] as String?) ?? '';
        List<dynamic> videosJson = Data['items'];
        data=videosJson.map((json)=>Video.fromJson(json as Map<String,dynamic>)).toList();
      }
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
    return data;
  }
}