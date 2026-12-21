import 'dart:convert';

import 'package:multiview_app/Receiver%20models/channel_data.dart';

class Channel{
  final int ChannelID;
  final String ChannelHeader;
  final int YoutubeChannelID;
  final String ChannelName;
  String? ChannelThumbnail;

  Channel({
    required this.ChannelID,
    required this.ChannelHeader,
    required this.YoutubeChannelID,
    required this.ChannelName,
    this.ChannelThumbnail,
  });

  factory Channel.fromJson(Map<String,dynamic>json)=>Channel(
      ChannelID: json['channelID'],
      ChannelHeader: json['channelHeader'],
      YoutubeChannelID: json['id'],
      ChannelName: json['snippet']['title'],
      ChannelThumbnail: json['snippet']['thumbnails']['default']['url']
  );
  Map<String,dynamic>toJson(ChannelData channel_data)=>{
    "channelID":ChannelID,
    "channelHeader": jsonEncode([channel_data.title,channel_data.profilePictureUrl,channel_data.subscriberCount,channel_data.uploadPlaylistId]),
    "youtubeChannelID": channel_data.id,
    "channelName":channel_data.title,
    "channelThumbnail":channel_data.profilePictureUrl
  };
}