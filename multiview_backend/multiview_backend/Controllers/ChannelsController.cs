using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using multiview_backend.Models;
using multiview_backend.Data;

[Route("api/[controller]")]
[ApiController]
public class ChannelsController : ControllerBase
{
    private readonly AppDbContext _context;
    public ChannelsController(AppDbContext context)
    {
        _context = context;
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
}
