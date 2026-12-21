class Video {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String channelTitle;

  Video({
   required this.id,
   required this.title,
   required this.thumbnailUrl,
   required this.channelTitle,
  });

  factory Video.fromJson(Map<String, dynamic> snippet)=>Video(
    id: snippet['resourceId']['videoId'],
    title: snippet['title'],
    thumbnailUrl: snippet['thumbnails']['high']['url'],
    channelTitle: snippet['channelTitle'],
  );
}