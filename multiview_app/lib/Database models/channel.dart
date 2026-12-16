class Channel{
  final int ChannelID;
  final String ChannelHeader;
  const Channel({
    required this.ChannelID,
    required this.ChannelHeader,
  });

  factory Channel.fromJson(Map<String,dynamic>json)=> Channel(
      ChannelID: json['ChannelID'],
      ChannelHeader: json['ChannelHeader']
  );
  Map<String,dynamic> toJson()=>{
    "ChannelID":ChannelID,
    "ChannelHeader":ChannelHeader
  };
}