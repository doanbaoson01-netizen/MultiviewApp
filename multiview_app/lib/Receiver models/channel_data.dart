

import 'package:multiview_app/Receiver%20models/video_data.dart';

class ChannelData {
  final String id;
  final String title;
  final String profilePictureUrl;
  final String subscriberCount;
  final String videoCount;
  final String uploadPlaylistId;
  List<Video>? videos;
  ChannelData({
   required this.id,
   required this.title,
   required this.profilePictureUrl,
   required this.subscriberCount,
   required this.videoCount,
   required this.uploadPlaylistId,
    this.videos,
  });

  factory ChannelData.fromJson(Map<String,dynamic>json)=>ChannelData(
      id: json['id'],
      title: json['snippet']['title'],
      profilePictureUrl:json['snippet']['thumbnails']['default']['url'],
      subscriberCount: json['statistics']['subscriberCount'],
      videoCount: json['statistics']['videoCount'],
      uploadPlaylistId: json['contentDetails']['relatedPlaylists']['uploads'],
  );
}