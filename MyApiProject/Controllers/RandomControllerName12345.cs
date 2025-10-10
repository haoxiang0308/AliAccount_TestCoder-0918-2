using Microsoft.AspNetCore.Mvc;

namespace MyApiProject.Controllers
{
    [ApiController]
    [Route("[controller]")]
    public class RandomControllerName12345 : ControllerBase
    {
        [HttpGet]
        public IActionResult Get()
        {
            return Ok("This is the random controller.");
        }
    }
}