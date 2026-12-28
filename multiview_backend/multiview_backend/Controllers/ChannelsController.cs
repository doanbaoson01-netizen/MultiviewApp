using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using multiview_backend.Models;
using multiview_backend.Data;
using multiview_backend.Services;

[Route("api/[controller]")]
[ApiController]
public class ChannelsController : ControllerBase
{
    private readonly AppDbContext _context;
    private readonly YoutubeService _youtubeService;
    private readonly HolodexService _holodexService;
    public ChannelsController(AppDbContext context, YoutubeService youtubeService, HolodexService holodexService)
    {
        _context = context;
        _youtubeService = youtubeService;
        _holodexService = holodexService;
    }

    // GET: api/Channel
    [HttpGet]
    public async Task<ActionResult<IEnumerable<Channel>>> GetChannel()
    {
        return await _context.Channels.ToListAsync();
    }

    // GET: api/Channel/5
    [HttpGet("{channelid}")]
    public async Task<ActionResult<Channel>> GetChannel(int channelid)
    {
        var channel = await _context.Channels.FindAsync(channelid);

        if (channel == null)
        {
            return NotFound();
        }

        return channel;
    }

    // PUT: api/Channel/5
    // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
    [HttpPut("{channelid}")]
    public async Task<IActionResult> PutChannel(int? channelid, Channel channel)
    {
        if (channelid != channel.ChannelID)
        {
            return BadRequest();
        }

        _context.Entry(channel).State = EntityState.Modified;

        try
        {
            await _context.SaveChangesAsync();
        }
        catch (DbUpdateConcurrencyException)
        {
            if (!ChannelExists(channelid))
            {
                return NotFound();
            }
            else
            {
                throw;
            }
        }

        return NoContent();
    }

    // POST: api/Channel
    // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
    [HttpPost]
    public async Task<ActionResult<Channel>> PostChannel(Channel channel)
    {
        _context.Channels.Add(channel);
        await _context.SaveChangesAsync();

        return CreatedAtAction("GetChannel", new { channelid = channel.ChannelID }, channel);
    }

    // DELETE: api/Channel/5
    [HttpDelete("{channelid}")]
    public async Task<IActionResult> DeleteChannel(int? channelid)
    {
        var channel = await _context.Channels.FindAsync(channelid);
        if (channel == null)
        {
            return NotFound();
        }

        _context.Channels.Remove(channel);
        await _context.SaveChangesAsync();

        return NoContent();
    }

    private bool ChannelExists(int? channelid)
    {
        return _context.Channels.Any(e => e.ChannelID == channelid);
    }

    //GET: api/channels/favorites/1
    [HttpGet("favorites/{userId:int}")]
    public async Task<IActionResult> GetFavoriteChannels(int userId)
    {
        var channels = await _context.Favorites.Where(f => f.UserID == userId).
        Join(_context.Channels, f => f.ChannelID, c => c.ChannelID, 
        (f, c) => new {c.ChannelID, c.ChannelName, c.YoutubeChannelID, c.ChannelThumbnail})
        .ToListAsync(); 
        return Ok(channels);
    }

    //GET: api/channels/upcoming
    [HttpGet("upcoming")]
    public async Task<IActionResult> GetUpcomingStreams()
    {
        var channels = await _context.Channels.ToListAsync();
        var channelIds = channels.Where(c => !string.IsNullOrWhiteSpace(c.YoutubeChannelID))
        .Select(c => c.YoutubeChannelID).Distinct().ToList();

        int missingIds = channels.Count(c =>
        string.IsNullOrWhiteSpace(c.YoutubeChannelID));

        int duplicateIds = channels.Count(c =>
            !string.IsNullOrWhiteSpace(c.YoutubeChannelID))
            - channelIds.Count;

        Console.WriteLine($"Database channels: {channels.Count}");
        Console.WriteLine($"Missing YouTube IDs: {missingIds}");
        Console.WriteLine($"Duplicate YouTube IDs: {duplicateIds}");
        Console.WriteLine($"Unique YouTube IDs: {channelIds.Count}");

        if(channelIds.Count == 0)
        {
            return Ok(Array.Empty<object>());
        }

        Console.WriteLine($"Channels with YouTube ID: {channelIds.Count}");
        foreach (var channel in channels.Where(c =>
            string.IsNullOrWhiteSpace(c.YoutubeChannelID)))
        {
            Console.WriteLine(
                $"MISSING ID -> DB ID: {channel.ChannelID} | " +
                $"Name: {channel.ChannelName} | " +
                $"Header: {channel.ChannelHeader}"
            );
        }

        foreach (var channel in channels)
        {
            Console.WriteLine(
            $"DB ID: {channel.ChannelID} | " +
            $"Name: {channel.ChannelName} | " +
            $"YouTube ID: {channel.YoutubeChannelID}"
            );
        }
        
        var result = await _holodexService.GetLiveVideosAsync(channelIds);

        var relevantStreams = result.Where(s => s.Status == "live" || s.Status == "upcoming")
        .Where(s => s.Channel != null).ToList();

        var streamResults = relevantStreams.Join(channels, stream => stream.Channel!.Id, channel => channel.YoutubeChannelID,
        (stream, channel) => new
        {
            VideoId = stream.Id,
            stream.Title,
            Status = stream.Status,

            ChannelID = channel.ChannelID,
            ChannelName = channel.ChannelName,
            ChannelThumbnail = stream.Channel!.Photo,

            stream.StartScheduled,
            stream.StartActual
        }).ToList();

        // return Ok(upcomingStreams);
        return Ok(streamResults);
    }


    [HttpPost("resolve-ids")]
    public async Task<IActionResult> ResolveChannelIds()
    {
        var channels = await _context.Channels.ToListAsync();

        int updated = 0;
        int notFound = 0;
        int skipped = 0;

        foreach (var channel in channels)
        {
            // Skip channels that already have an ID.
            if (!string.IsNullOrWhiteSpace(channel.YoutubeChannelID))
            {
                skipped++;
                continue;
            }

            // Skip channels without a handle.
            if (string.IsNullOrWhiteSpace(channel.ChannelHeader))
            {
                skipped++;
                continue;
            }

            var channelId = await _youtubeService.GetChannelIdByHandleAsync(
                channel.ChannelHeader
            );

            if (channelId == null)
            {
                notFound++;
                continue;
            }

            channel.YoutubeChannelID = channelId;
            updated++;
        }

        await _context.SaveChangesAsync();

        return Ok(new
        {
            Updated = updated,
            NotFound = notFound,
            Skipped = skipped
        });
    }

    //Test
    // [HttpGet("test-holodex")]
    // public async Task<IActionResult> TestHolodex()
    // {
    //     var channelIds = await _context.Channels.Where(c => !string.IsNullOrWhiteSpace(c.YoutubeChannelID))
    //     .Select(c=>c.YoutubeChannelID).Distinct().ToListAsync();

    //     var result = await _holodexService.GetLiveVideosAsync(channelIds);

    //     return Ok(result);
    // }

    [HttpGet("test-holodex-channel")]
    public async Task<IActionResult> TestHolodexChannel()
    {
        await _holodexService.TestChannelEndpointAsync();

        return Ok("Test completed. Check the backend console.");
    }

    [HttpGet("test-risu")]
    public async Task<IActionResult> TestRisu()
    {
        await _holodexService.TestRisuAsync();
        await _holodexService.TestRisuVideoAsync();
        return Ok("Risu test completed. Check backend console.");
    }
    [HttpGet("test-raora")]
    public async Task<IActionResult> TestRaora()
    {
        await _holodexService.TestRaoraAsync();
        await _holodexService.TestRaoraChannelAsync();
        await _holodexService.TestAllHololiveChannelsAsync();
        return Ok("Raora test completed. Check backend console.");
    }
}
