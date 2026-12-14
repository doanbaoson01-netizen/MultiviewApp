class Favorite {
  final int UserID;
  final int ChannelID;
  const Favorite({
    required this.UserID,
    required this.ChannelID,
  });

  factory Favorite.fromJson(Map<String,dynamic> json)=>Favorite(
      UserID: json['UserID'],
      ChannelID: json['ChannelID']
  );

  Map<String,dynamic> toJson()=>{
    "UserID":UserID,
    "ChannelID":ChannelID,
  };
}