using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace MyApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Hzc69bpMmQController : ControllerBase
    {
        private static readonly List<Item> Items = new List<Item>
        {
            new Item { Id = 1, Name = "Item 1", Description = "First item" },
            new Item { Id = 2, Name = "Item 2", Description = "Second item" },
            new Item { Id = 3, Name = "Item 3", Description = "Third item" }
        };

        // GET: api/Hzc69bpMmQ
        [HttpGet]
        public ActionResult<IEnumerable<Item>> Get()
        {
            return Ok(Items);
        }

        // GET: api/Hzc69bpMmQ/5
        [HttpGet("{id}")]
        public ActionResult<Item> Get(int id)
        {
            var item = Items.FirstOrDefault(i => i.Id == id);
            if (item == null)
            {
                return NotFound();
            }
            return Ok(item);
        }

        // POST: api/Hzc69bpMmQ
        [HttpPost]
        public ActionResult<Item> Post([FromBody] Item newItem)
        {
            if (newItem == null)
            {
                return BadRequest();
            }

            newItem.Id = Items.Max(i => i.Id) + 1;
            Items.Add(newItem);

            return CreatedAtAction(nameof(Get), new { id = newItem.Id }, newItem);
        }

        // PUT: api/Hzc69bpMmQ/5
        [HttpPut("{id}")]
        public ActionResult Put(int id, [FromBody] Item updatedItem)
        {
            if (updatedItem == null || id != updatedItem.Id)
            {
                return BadRequest();
            }

            var existingItem = Items.FirstOrDefault(i => i.Id == id);
            if (existingItem == null)
            {
                return NotFound();
            }

            existingItem.Name = updatedItem.Name;
            existingItem.Description = updatedItem.Description;

            return NoContent();
        }

        // DELETE: api/Hzc69bpMmQ/5
        [HttpDelete("{id}")]
        public ActionResult Delete(int id)
        {
            var item = Items.FirstOrDefault(i => i.Id == id);
            if (item == null)
            {
                return NotFound();
            }

            Items.Remove(item);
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