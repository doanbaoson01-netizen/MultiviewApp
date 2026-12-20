class Favorite {
  final String id;
  final int UserID;
  final int ChannelID;
  const Favorite({
    required this.id,
    required this.UserID,
    required this.ChannelID,
  });

  factory Favorite.fromJson(Map<String,dynamic> json)=>Favorite(
      id:json['id'],
      UserID: json['userID'],
      ChannelID: json['channelID']
  );

  Map<String,dynamic> toJson()=>{
    "id":id,
    "userID":UserID,
    "channelID":ChannelID,
  };
}