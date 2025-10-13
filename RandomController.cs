using Microsoft.AspNetCore.Mvc;

namespace MyApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        // GET: api/Random
        [HttpGet]
        public IActionResult Get()
        {
            var random = new { value = new Random().Next() };
            return Ok(random);
        }

        // GET: api/Random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var random = new { value = id * new Random().Next() };
            return Ok(random);
        }

        // POST: api/Random
        [HttpPost]
        public IActionResult Post([FromBody] int seed)
        {
            var random = new { value = new Random(seed).Next() };
            return Ok(random);
        }
    }
}