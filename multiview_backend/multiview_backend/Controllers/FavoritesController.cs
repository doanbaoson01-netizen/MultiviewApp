using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using multiview_backend.Models;
using multiview_backend.Data;

[Route("api/[controller]")]
[ApiController]
public class FavoritesController : ControllerBase
{
    private readonly AppDbContext _context;
    public FavoritesController(AppDbContext context)
    {
        _context = context;
    }

    // GET: api/Favorite
    [HttpGet]
    public async Task<ActionResult<IEnumerable<Favorite>>> GetFavorite()
    {
        return await _context.Favorites.ToListAsync();
    }

    // GET: api/Favorite/5
    [HttpGet("{id}")]
    public async Task<ActionResult<Favorite>> GetFavorite(System.Guid id)
    {
        var favorite = await _context.Favorites.FindAsync(id);

        if (favorite == null)
        {
            return NotFound();
        }

        return favorite;
    }

    // PUT: api/Favorite/5
    // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
    [HttpPut("{id}")]
    public async Task<IActionResult> PutFavorite(System.Guid? id, Favorite favorite)
    {
        if (id != favorite.Id)
        {
            return BadRequest();
        }

        _context.Entry(favorite).State = EntityState.Modified;

        try
        {
            await _context.SaveChangesAsync();
        }
        catch (DbUpdateConcurrencyException)
        {
            if (!FavoriteExists(id))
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

    // POST: api/Favorite
    // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
    [HttpPost]
    public async Task<ActionResult<Favorite>> PostFavorite(Favorite favorite)
    {
        _context.Favorites.Add(favorite);
        await _context.SaveChangesAsync();

        return CreatedAtAction("GetFavorite", new { id = favorite.Id }, favorite);
    }

    // DELETE: api/Favorite/5
    [HttpDelete("{id}")]
    public async Task<IActionResult> DeleteFavorite(System.Guid? id)
    {
        var favorite = await _context.Favorites.FindAsync(id);
        if (favorite == null)
        {
            return NotFound();
        }

        _context.Favorites.Remove(favorite);
        await _context.SaveChangesAsync();

        return NoContent();
    }

    private bool FavoriteExists(System.Guid? id)
    {
        return _context.Favorites.Any(e => e.Id == id);
    }
}
