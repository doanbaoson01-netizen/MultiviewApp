class Video {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String channelTitle;
  final String viewCount;

  Video({
   required this.id,
   required this.title,
   required this.thumbnailUrl,
   required this.channelTitle,
    required this.viewCount
  });

  factory Video.fromJson(Map<String, dynamic> item)=>Video(
    id: item['id'],
    title: item['snippet']['title'],
    thumbnailUrl: item['snippet']['thumbnails']['high']['url'],
    channelTitle: item['snippet']['channelTitle'],
    viewCount: item['statistics']['viewCount']
  );
}