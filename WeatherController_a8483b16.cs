using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace MyApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class WeatherController : ControllerBase
    {
        private static readonly List<WeatherForecast> SampleData = new List<WeatherForecast>
        {
            new WeatherForecast { Id = 1, Date = new System.DateTime(2023, 1, 1), TemperatureC = 25, Summary = "Warm" },
            new WeatherForecast { Id = 2, Date = new System.DateTime(2023, 1, 2), TemperatureC = -5, Summary = "Cold" },
            new WeatherForecast { Id = 3, Date = new System.DateTime(2023, 1, 3), TemperatureC = 15, Summary = "Mild" },
            new WeatherForecast { Id = 4, Date = new System.DateTime(2023, 1, 4), TemperatureC = 35, Summary = "Hot" },
            new WeatherForecast { Id = 5, Date = new System.DateTime(2023, 1, 5), TemperatureC = 0, Summary = "Freezing" }
        };

        /// <summary>
        /// Gets all weather forecasts
        /// </summary>
        [HttpGet]
        public IEnumerable<WeatherForecast> Get()
        {
            return SampleData;
        }

        /// <summary>
        /// Gets a specific weather forecast by ID
        /// </summary>
        [HttpGet("{id}")]
        public ActionResult<WeatherForecast> Get(int id)
        {
            var forecast = SampleData.FirstOrDefault(p => p.Id == id);
            if (forecast == null)
            {
                return NotFound();
            }
            return forecast;
        }

        /// <summary>
        /// Creates a new weather forecast
        /// </summary>
        [HttpPost]
        public ActionResult<WeatherForecast> Post([FromBody] WeatherForecast forecast)
        {
            forecast.Id = SampleData.MaxBy(p => p.Id).Id + 1;
            SampleData.Add(forecast);
            return CreatedAtAction(nameof(Get), new { id = forecast.Id }, forecast);
        }

        /// <summary>
        /// Updates an existing weather forecast
        /// </summary>
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] WeatherForecast forecast)
        {
            var existingForecast = SampleData.FirstOrDefault(p => p.Id == id);
            if (existingForecast == null)
            {
                return NotFound();
            }

            existingForecast.Date = forecast.Date;
            existingForecast.TemperatureC = forecast.TemperatureC;
            existingForecast.Summary = forecast.Summary;

            return NoContent();
        }

        /// <summary>
        /// Deletes a weather forecast
        /// </summary>
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var forecast = SampleData.FirstOrDefault(p => p.Id == id);
            if (forecast == null)
            {
                return NotFound();
            }

            SampleData.Remove(forecast);
            return NoContent();
        }
    }

    public class WeatherForecast
    {
        public int Id { get; set; }
        public System.DateTime Date { get; set; }
        public int TemperatureC { get; set; }
        public string Summary { get; set; }
    }
}