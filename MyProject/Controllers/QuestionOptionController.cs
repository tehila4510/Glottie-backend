using Common;
using Common.Dto.Question;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Repository.Entities;
using Services.Interfaces;
using System.Threading.Tasks;

// For more information on enabling Web API for empty projects, visit https://go.microsoft.com/fwlink/?LinkID=397860

namespace MyProject.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class QuestionOptionController : ControllerBase
    {
        private IConfiguration _configuration;
        private readonly IService<QuestionOptionDto> service;
        public QuestionOptionController(IConfiguration _configuration, IService<QuestionOptionDto> service)
        {
            this._configuration = _configuration;
            this.service = service;
        }
        // GET: api/<QuestionOptionController>
        [HttpGet]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult> Get()
        {
            var lst = await service.GetAll();
            return Ok(lst);
        }

        // GET api/<QuestionOptionController>/5
        [HttpGet("{id}")]
        public async Task<IActionResult> Get(int id)
        {
            var result = await service.GetById(id);

            if (result == null)
                return NotFound();

            return Ok(result);
        }

        // POST api/<QuestionOptionController>
        [HttpPost]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult> Post([FromForm] QuestionOptionDto value)
        {
            var v = await service.Add(value);
            return CreatedAtAction(nameof(Get), new { id = v.OptionId }, v);
        }

        // PUT api/<QuestionOptionController>/5
        [HttpPut("{id}")]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult> Put(int id, [FromForm] QuestionOptionDto value)
        {
            var updatedOption = await service.Update(id, value);
            return Ok(updatedOption);
        }

        // DELETE api/<QuestionOptionController>/5
        [HttpDelete("{id}")]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult> Delete(int id)
        {
            await service.Delete(id);
            return NoContent();
        }
    }
}
