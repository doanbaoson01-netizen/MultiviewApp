namespace multiview_backend.Models.Holodex
{
    public class HolodexStream
    {
        public string? Id { get; set; }
        public string? Title { get; set; }
        public string? Type { get; set; }
        public string? TopicId { get; set; }
        public DateTime? PublishedAt { get; set; }
        public DateTime? AvailableAt { get; set; }
        public int? Duration { get; set; }
        public string? Status { get; set; }
        public DateTime? StartScheduled { get; set; }
        public DateTime? StartActual { get; set; }
        public int? LiveViewers { get; set; }
        public HolodexChannel? Channel { get; set; }
        public List<HolodexChannel>? Mentions { get; set; }
    }
}
