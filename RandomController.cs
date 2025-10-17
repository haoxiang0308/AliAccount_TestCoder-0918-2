using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        [HttpGet]
        public IEnumerable<string> Get()
        {
            var rng = new Random();
            return Enumerable.Range(1, 5).Select(index => Summaries[rng.Next(Summaries.Length)])
                .ToArray();
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id < 0)
            {
                return BadRequest("ID cannot be negative");
            }

            var rng = new Random();
            var result = new { Id = id, Value = Summaries[rng.Next(Summaries.Length)] };
            return Ok(result);
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            var response = new { Id = new Random().Next(1, 100), Value = value, Timestamp = DateTime.UtcNow };
            return Ok(response);
        }
    }
}