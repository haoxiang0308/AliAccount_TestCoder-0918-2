using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace MyApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class eqSdrCzQ9fController : ControllerBase
    {
        private static List<Item> items = new List<Item>
        {
            new Item { Id = 1, Name = "Item 1", Description = "First item" },
            new Item { Id = 2, Name = "Item 2", Description = "Second item" },
            new Item { Id = 3, Name = "Item 3", Description = "Third item" }
        };

        // GET: api/eqSdrCzQ9f
        [HttpGet]
        public ActionResult<IEnumerable<Item>> Get()
        {
            return Ok(items);
        }

        // GET: api/eqSdrCzQ9f/5
        [HttpGet("{id}")]
        public ActionResult<Item> Get(int id)
        {
            var item = items.FirstOrDefault(i => i.Id == id);
            if (item == null)
            {
                return NotFound();
            }
            return Ok(item);
        }

        // POST: api/eqSdrCzQ9f
        [HttpPost]
        public ActionResult<Item> Post([FromBody] Item newItem)
        {
            if (newItem == null)
            {
                return BadRequest();
            }

            newItem.Id = items.Max(i => i.Id) + 1;
            items.Add(newItem);

            return CreatedAtAction(nameof(Get), new { id = newItem.Id }, newItem);
        }

        // PUT: api/eqSdrCzQ9f/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] Item updatedItem)
        {
            if (updatedItem == null || id != updatedItem.Id)
            {
                return BadRequest();
            }

            var existingItem = items.FirstOrDefault(i => i.Id == id);
            if (existingItem == null)
            {
                return NotFound();
            }

            existingItem.Name = updatedItem.Name;
            existingItem.Description = updatedItem.Description;

            return NoContent();
        }

        // DELETE: api/eqSdrCzQ9f/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var item = items.FirstOrDefault(i => i.Id == id);
            if (item == null)
            {
                return NotFound();
            }

            items.Remove(item);
            return NoContent();
        }
    }

    public class Item
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
    }
}