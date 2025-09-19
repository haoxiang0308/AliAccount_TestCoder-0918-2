using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace MyWebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class WeatherController : ControllerBase
    {
        private static readonly List<WeatherForecast> forecasts = new List<WeatherForecast>
        {
            new WeatherForecast { Date = "2023-01-01", TemperatureC = 25, Summary = "Warm" },
            new WeatherForecast { Date = "2023-01-02", TemperatureC = -5, Summary = "Cold" },
            new WeatherForecast { Date = "2023-01-03", TemperatureC = 15, Summary = "Mild" }
        };

        [HttpGet]
        public IEnumerable<WeatherForecast> Get()
        {
            return forecasts;
        }

        [HttpGet("{date}")]
        public ActionResult<WeatherForecast> Get(string date)
        {
            var forecast = forecasts.FirstOrDefault(f => f.Date == date);
            if (forecast == null)
            {
                return NotFound();
            }
            return forecast;
        }

        [HttpPost]
        public ActionResult<WeatherForecast> Post(WeatherForecast forecast)
        {
            forecasts.Add(forecast);
            return CreatedAtAction(nameof(Get), new { date = forecast.Date }, forecast);
        }

        [HttpPut("{date}")]
        public IActionResult Put(string date, WeatherForecast updatedForecast)
        {
            var forecast = forecasts.FirstOrDefault(f => f.Date == date);
            if (forecast == null)
            {
                return NotFound();
            }

            forecast.TemperatureC = updatedForecast.TemperatureC;
            forecast.Summary = updatedForecast.Summary;
            return NoContent();
        }

        [HttpDelete("{date}")]
        public IActionResult Delete(string date)
        {
            var forecast = forecasts.FirstOrDefault(f => f.Date == date);
            if (forecast == null)
            {
                return NotFound();
            }

            forecasts.Remove(forecast);
            return NoContent();
        }
    }

    public class WeatherForecast
    {
        public string Date { get; set; }
        public int TemperatureC { get; set; }
        public string Summary { get; set; }
    }
}