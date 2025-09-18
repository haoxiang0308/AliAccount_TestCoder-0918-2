using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace MyWebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController_3ec7c31a : ControllerBase
    {
        private static readonly List<string> Items = new List<string>
        {
            "Item 1",
            "Item 2",
            "Item 3",
            "Item 4",
            "Item 5"
        };

        // GET: api/RandomController_3ec7c31a
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return Ok(Items);
        }

        // GET: api/RandomController_3ec7c31a/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= Items.Count)
            {
                return NotFound();
            }
            return Ok(Items[id]);
        }

        // POST: api/RandomController_3ec7c31a
        [HttpPost]
        public ActionResult<string> Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            Items.Add(value);
            return CreatedAtAction(nameof(Get), new { id = Items.Count - 1 }, value);
        }

        // PUT: api/RandomController_3ec7c31a/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            if (id < 0 || id >= Items.Count)
            {
                return NotFound();
            }

            Items[id] = value;
            return NoContent();
        }

        // DELETE: api/RandomController_3ec7c31a/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= Items.Count)
            {
                return NotFound();
            }

            Items.RemoveAt(id);
            return NoContent();
        }
    }
}