class Channel{
  final int ChannelID;
  final String ChannelHeader;
  const Channel({
    required this.ChannelID,
    required this.ChannelHeader,
  });

  factory Channel.fromJson(Map<String,dynamic>json)=>Channel(
      ChannelID: json['channelID'],
      ChannelHeader: json['channelHeader']
  );
  Map<String,dynamic>toJson()=>{
    "channelID":ChannelID,
    "channelHeader":ChannelHeader
  };
}