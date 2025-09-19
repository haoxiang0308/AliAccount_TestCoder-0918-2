using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;

namespace MyApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ItemsController : ControllerBase
    {
        private static readonly List<string> Items = new List<string>
        {
            "Item 1",
            "Item 2",
            "Item 3"
        };

        // GET: api/items
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return Ok(Items);
        }

        // GET: api/items/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= Items.Count)
            {
                return NotFound();
            }
            return Ok(Items[id]);
        }

        // POST: api/items
        [HttpPost]
        public ActionResult<string> Post([FromBody] string value)
        {
            Items.Add(value);
            return CreatedAtAction(nameof(Get), new { id = Items.Count - 1 }, value);
        }

        // PUT: api/items/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= Items.Count)
            {
                return NotFound();
            }
            
            Items[id] = value;
            return NoContent();
        }

        // DELETE: api/items/5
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