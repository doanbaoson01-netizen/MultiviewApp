namespace multiview_backend.Models;

public class Channel
{
    public int ChannelID { get; set; }
    public string ChannelHeader { get; set; } = string.Empty;
    public string YoutubeChannelID {get; set;}
    public string ChannelName{get; set;}
    public string? ChannelThumbnail {get; set;}
}