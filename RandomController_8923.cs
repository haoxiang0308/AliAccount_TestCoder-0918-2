using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        // GET: api/Random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { Value = new Random().Next(1, 100) };
            return Ok(randomValue);
        }

        // GET: api/Random/5
        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var randomValue = new { Id = id, Value = new Random().Next(1, 100) };
            return Ok(randomValue);
        }

        // POST: api/Random
        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            // Simulate creating a new random value based on input
            var response = new { Message = "Data received, new random value generated", NewValue = new Random().Next(1, 100) };
            return Ok(response);
        }
    }
}