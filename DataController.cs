using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class DataController : ControllerBase
    {
        private readonly ILogger<DataController> _logger;

        public DataController(ILogger<DataController> logger)
        {
            _logger = logger;
        }

        // GET: api/data
        [HttpGet]
        public IActionResult Get()
        {
            var data = new { 
                Id = new Random().Next(1, 100), 
                Name = "Sample Data",
                Description = "This is a sample data object",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(data);
        }

        // GET: api/data/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var data = new { 
                Id = id, 
                Name = $"Data {id}",
                Description = $"This is data object with ID {id}",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(data);
        }

        // POST: api/data
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            var response = new { 
                Message = "Data created successfully",
                CreatedAt = DateTime.UtcNow,
                Data = value
            };
            return CreatedAtAction(nameof(Get), new { id = new Random().Next(1, 100) }, response);
        }

        // PUT: api/data/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            var response = new { 
                Message = $"Data updated for ID {id}",
                UpdatedAt = DateTime.UtcNow,
                Id = id,
                Data = value
            };
            return Ok(response);
        }

        // DELETE: api/data/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var response = new { 
                Message = $"Data with ID {id} has been deleted",
                DeletedAt = DateTime.UtcNow,
                Id = id
            };
            return Ok(response);
        }
    }
}