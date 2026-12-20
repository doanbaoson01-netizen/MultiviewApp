using System.ComponentModel.DataAnnotations;

namespace multiview_backend.Models;

public class Favorite
{
    [Key]
    public Guid Id { get; set; }
    public int UserID { get; set; }
    public int ChannelID { get; set; }
}