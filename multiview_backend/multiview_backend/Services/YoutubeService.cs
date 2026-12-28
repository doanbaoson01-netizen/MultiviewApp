using System.Net.Http.Json;
using System.Runtime.CompilerServices;
namespace multiview_backend.Services;

public class YoutubeService
{
    private readonly HttpClient _httpClient;
    private readonly string _apiKey;

    public YoutubeService(HttpClient httpClient, IConfiguration configuration)
    {
        _httpClient = httpClient;

        _apiKey = configuration["YouTube:ApiKey"]
            ?? throw new InvalidOperationException(
                "YouTube API key is missing."
            );
    }

    public async Task<List<UpcomingStream>> GetUpcomingStreamsAsync(string channelId)
    {
        string url =
            "https://www.googleapis.com/youtube/v3/search" +
            "?part=snippet" +
            $"&channelId={Uri.EscapeDataString(channelId)}" +
            "&type=video" +
            "&eventType=upcoming" +
            "&maxResults=10" +
            $"&key={Uri.EscapeDataString(_apiKey)}";

        // var response = await _httpClient.GetFromJsonAsync<YouTubeSearchResponse>(url);
        var httpResponse = await _httpClient.GetAsync(url);

        if (!httpResponse.IsSuccessStatusCode)
        {
            var error = await httpResponse.Content.ReadAsStringAsync();
            Console.WriteLine($"YouTube API Error ({(int)httpResponse.StatusCode}): {error}");
            return new List<UpcomingStream>();
        }

        var response = await httpResponse.Content.ReadFromJsonAsync<YouTubeSearchResponse>();

        return response?.Items
            .Where(item => !string.IsNullOrWhiteSpace(item.Id.VideoId))
            .Select(item => new UpcomingStream
            {
                VideoId = item.Id.VideoId!,
                Title = item.Snippet.Title ?? "",
                ChannelTitle = item.Snippet.ChannelTitle ?? "",
                ThumbnailUrl = item.Snippet.Thumbnails.Medium?.Url,
                PublishedAt = item.Snippet.PublishedAt
            })
            .ToList() ?? new List<UpcomingStream>();
    }

    public async Task<string> GetChannelIdByHandleAsync(string handle)
    {
        handle = handle.Trim().TrimStart('@');
        string url = "https://www.googleapis.com/youtube/v3/channels" +
        "?part=id,snippet" +
        $"&forHandle={Uri.EscapeDataString(handle)}" +
        $"&key={Uri.EscapeDataString(_apiKey)}";

        var response = await _httpClient.GetFromJsonAsync<YouTubeChannelResponse>(url);
        return response?.Items.FirstOrDefault()?.Id;
    }
}

// YouTube API response models

public class YouTubeSearchResponse
{
    public List<YouTubeSearchItem> Items { get; set; } = new();
}

public class YouTubeSearchItem
{
    public YouTubeVideoId Id { get; set; } = new();
    public YouTubeSnippet Snippet { get; set; } = new();
}

public class YouTubeVideoId
{
    public string? VideoId { get; set; }
}

public class YouTubeSnippet
{
    public string? Title { get; set; }
    public string? ChannelTitle { get; set; }
    public string? PublishedAt { get; set; }
    public YouTubeThumbnails Thumbnails { get; set; } = new();
}

public class YouTubeThumbnails
{
    public YouTubeThumbnail? Medium { get; set; }
}

public class YouTubeThumbnail
{
    public string? Url { get; set; }
}

// Data returned to our application

public class UpcomingStream
{
    public string VideoId { get; set; } = "";
    public string Title { get; set; } = "";
    public string ChannelTitle { get; set; } = "";
    public string? ThumbnailUrl { get; set; }
    public string? PublishedAt { get; set; }
}

public class YouTubeChannelResponse
{
    public List<YouTubeChannelItem> Items {get; set;} = new();
}

public class YouTubeChannelItem
{
    public string Id {get; set;} = "";
}
