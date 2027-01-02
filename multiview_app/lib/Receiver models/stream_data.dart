class StreamData {
  final String videoId;
  final String title;
  final String status;
  final int channelId;
  final String channelName;
  final String? channelThumbnail;
  final DateTime? startScheduled;
  final DateTime? startActual;
  StreamData({
    required this.videoId,
    required this.title,
    required this.status,
    required this.channelId,
    required this.channelName,
    this.channelThumbnail,
    this.startScheduled,
    this.startActual
  });
  factory StreamData.fromJson(Map<String, dynamic> json)
  => StreamData(videoId: json['videoId'] as String,
      title: json['title'] as String, status: json['status'] as String, channelId: json['channelID'] as int,
      channelName: json['channelName'] as String, channelThumbnail: json['channelThumbnail'] as String?,
      startScheduled: json['startScheduled'] != null ? DateTime.parse(json['startScheduled']) : null,
      startActual: json['startActual'] != null ? DateTime.parse(json['startActual']) : null);
}