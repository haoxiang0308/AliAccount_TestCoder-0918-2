using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Random Item", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}", 
                Description = "This is a randomly generated item", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("Received POST request with data: {@Data}", data);
            
            var response = new { 
                Message = "Data received successfully", 
                ProcessedAt = DateTime.UtcNow,
                Status = "Success"
            };
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            _logger.LogInformation("Received PUT request for ID {Id} with data: {@Data}", id, data);
            
            var response = new { 
                Message = $"Item {id} updated successfully", 
                UpdatedId = id,
                ProcessedAt = DateTime.UtcNow,
                Status = "Success"
            };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            _logger.LogInformation("Deleted item with ID {Id}", id);
            
            var response = new { 
                Message = $"Item {id} deleted successfully", 
                DeletedId = id,
                ProcessedAt = DateTime.UtcNow,
                Status = "Success"
            };
            return Ok(response);
        }
    }
}