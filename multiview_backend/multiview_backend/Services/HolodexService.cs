using multiview_backend.Models.Holodex;
using System.Text.Json;

namespace multiview_backend.Services
{
    public class HolodexService
    {
        private readonly HttpClient _httpClient;
        private readonly string _apiKey;

        private readonly JsonSerializerOptions _jsonOptions = new()
        {
            PropertyNamingPolicy = JsonNamingPolicy.SnakeCaseLower
        };

        public HolodexService(HttpClient http, IConfiguration configuration)
        {
            _httpClient = http;
            _apiKey = configuration["Holodex:ApiKey"]
                ?? throw new InvalidOperationException("Holodex API key is missing.");
        }

        public async Task<List<HolodexStream>> GetLiveVideosAsync(List<string> channelIds)
        {
            Console.WriteLine("\n========== HOLODEX REQUEST ==========");

            Console.WriteLine($"Channels requested: {channelIds.Count}");

            foreach (var channelId in channelIds)
            {
                Console.WriteLine($"Request channel ID: {channelId}");
            }

            string channels = Uri.EscapeDataString(string.Join(",", channelIds));
            string url = $"https://holodex.net/api/v2/users/live?channels={channels}";

            Console.WriteLine($"Request URL: {url}");

            using var request = new HttpRequestMessage(HttpMethod.Get, url);
            request.Headers.Add("X-APIKEY", _apiKey);

            try
            {
                using var response = await _httpClient.SendAsync(request);
                string content = await response.Content.ReadAsStringAsync();

                Console.WriteLine($"HTTP Status: {(int)response.StatusCode} ({response.StatusCode})");

                if (!response.IsSuccessStatusCode)
                {
                    Console.WriteLine($"Holodex error response: {content}");

                    throw new HttpRequestException(
                        $"Holodex API Error ({(int)response.StatusCode}): {content}"
                    );
                }

                var streams = JsonSerializer.Deserialize<List<HolodexStream>>(
                    content,
                    _jsonOptions
                ) ?? new List<HolodexStream>();

                Console.WriteLine($"Streams returned: {streams.Count}");
                Console.WriteLine("\n========== RETURNED STREAMS ==========");

                foreach (var stream in streams)
                {
                    Console.WriteLine(
                        $"Video ID: {stream.Id} | " +
                        $"Channel ID: {stream.Channel?.Id} | " +
                        $"Channel: {stream.Channel?.Name} | " +
                        $"Title: {stream.Title} | " +
                        $"Status: {stream.Status}"
                    );
                }

                Console.WriteLine("========== END HOLODEX RESPONSE ==========\n");

                return streams;
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Holodex request failed: {ex}");
                throw;
            }
        }

        public async Task TestChannelEndpointAsync()
        {
            const string url =
                "https://holodex.net/api/v2/channels/UC1DCedRgGHBdm81E1llLhOQ";

            using var request = new HttpRequestMessage(HttpMethod.Get, url);
            request.Headers.Add("X-APIKEY", _apiKey);

            using var response = await _httpClient.SendAsync(request);
            var responseBody = await response.Content.ReadAsStringAsync();

            Console.WriteLine($"Status Code: {(int)response.StatusCode}");
            Console.WriteLine($"Response: {responseBody}");
        }

        public async Task TestRisuAsync()
        {
            const string risuId = "UCzXqjh8Hm5RzcSmh3_4E39g";

            string url =
                $"https://holodex.net/api/v2/live?channel_id={risuId}&status=live&type=stream";

            using var request = new HttpRequestMessage(HttpMethod.Get, url);
            request.Headers.Add("X-APIKEY", _apiKey);

            using var response = await _httpClient.SendAsync(request);
            string content = await response.Content.ReadAsStringAsync();

            Console.WriteLine("\n========== RISU TEST ==========");
            Console.WriteLine($"HTTP Status: {(int)response.StatusCode}");
            Console.WriteLine($"Response: {content}");
            Console.WriteLine("========== END RISU TEST ==========\n");
        }

        public async Task TestRisuVideoAsync()
        {
            const string videoId = "29b6hm9-1F8";

            string url =
                $"https://holodex.net/api/v2/videos/{videoId}";

            using var request = new HttpRequestMessage(HttpMethod.Get, url);
            request.Headers.Add("X-APIKEY", _apiKey);

            using var response = await _httpClient.SendAsync(request);
            string content = await response.Content.ReadAsStringAsync();

            Console.WriteLine("\n========== RISU VIDEO TEST ==========");
            Console.WriteLine($"HTTP Status: {(int)response.StatusCode}");
            Console.WriteLine($"Response: {content}");
            Console.WriteLine("========== END RISU VIDEO TEST ==========\n");
        }

        public async Task TestRaoraAsync()
        {
            const string raoraId = "UCNAm-qnzmcRcu0sAWKF_-Eg";

            string url =
                $"https://holodex.net/api/v2/live?channel_id={raoraId}&status=live&type=stream";

            using var request = new HttpRequestMessage(HttpMethod.Get, url);
            request.Headers.Add("X-APIKEY", _apiKey);

            using var response = await _httpClient.SendAsync(request);
            string content = await response.Content.ReadAsStringAsync();

            Console.WriteLine("\n========== RAORA TEST ==========");
            Console.WriteLine($"HTTP Status: {(int)response.StatusCode}");
            Console.WriteLine($"Response: {content}");
            Console.WriteLine("========== END RAORA TEST ==========\n");
        }

        public async Task TestRaoraChannelAsync()
        {
            const string raoraId = "UCNAm-qnzmcRcu0sAWKF_-Eg";

            string url = $"https://holodex.net/api/v2/channels/{raoraId}";

            using var request = new HttpRequestMessage(HttpMethod.Get, url);
            request.Headers.Add("X-APIKEY", _apiKey);

            using var response = await _httpClient.SendAsync(request);
            string content = await response.Content.ReadAsStringAsync();

            Console.WriteLine("\n========== RAORA CHANNEL TEST ==========");
            Console.WriteLine($"HTTP Status: {(int)response.StatusCode}");
            Console.WriteLine($"Response: {content}");
            Console.WriteLine("========== END RAORA CHANNEL TEST ==========\n");
        }

        public async Task TestAllHololiveChannelsAsync()
        {
            int offset = 0;
            const int limit = 50;
            int totalChannels = 0;

            Console.WriteLine("\n========== HOLOLIVE CHANNEL TEST ==========");

            while (true)
            {
                string url =
                    $"https://holodex.net/api/v2/channels?org=Hololive&type=vtuber&limit={limit}&offset={offset}";

                using var request = new HttpRequestMessage(HttpMethod.Get, url);
                request.Headers.Add("X-APIKEY", _apiKey);

                using var response = await _httpClient.SendAsync(request);
                string content = await response.Content.ReadAsStringAsync();

                Console.WriteLine($"Request offset: {offset}");
                Console.WriteLine($"HTTP Status: {(int)response.StatusCode}");

                if (!response.IsSuccessStatusCode)
                {
                    Console.WriteLine($"Error: {content}");
                    break;
                }

                using var document = JsonDocument.Parse(content);
                var channels = document.RootElement;

                if (channels.ValueKind != JsonValueKind.Array)
                {
                    Console.WriteLine("Unexpected response format.");
                    break;
                }

                int count = channels.GetArrayLength();

                foreach (var channel in channels.EnumerateArray())
                {
                    string id = channel.GetProperty("id").GetString() ?? "";
                    string name = channel.GetProperty("name").GetString() ?? "";
                    string org = channel.TryGetProperty("org", out var orgValue)
                        ? orgValue.ToString()
                        : "";
                    string suborg = channel.TryGetProperty("suborg", out var suborgValue)
                        ? suborgValue.ToString()
                        : "";

                    Console.WriteLine(
                        $"ID: {id} | Name: {name} | Org: {org} | Suborg: {suborg}"
                    );
                }

                totalChannels += count;

                if (count < limit)
                    break;

                offset += limit;
            }

            Console.WriteLine($"TOTAL CHANNELS: {totalChannels}");
            Console.WriteLine("========== END HOLOLIVE CHANNEL TEST ==========\n");
        }
    }
}
