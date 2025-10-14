using Microsoft.AspNetCore.Mvc;

namespace MyApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { Value = new Random().Next(1, 100) };
            return Ok(randomValue);
        }

        // GET: api/random/echo/{id}
        [HttpGet("echo/{id}")]
        public IActionResult Echo(int id)
        {
            return Ok(new { EchoedId = id });
        }
    }
}