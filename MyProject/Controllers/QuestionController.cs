using Common;
using Common.Dto.Question;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Repository.Entities;
using Services.Interfaces;
using System.Security.Claims;
using System.Threading.Tasks;

// For more information on enabling Web API for empty projects, visit https://go.microsoft.com/fwlink/?LinkID=397860

namespace MyProject.Controllers
{

    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class QuestionController : ControllerBase
    {
        private IConfiguration _configuration;
        private readonly IService<QuestionDto> service;
        

        public QuestionController(IConfiguration _configuration, IService<QuestionDto> service)
        {
            this._configuration = _configuration;
            this.service = service;
        }
        // GET: api/<QuestionController>
        [HttpGet]
        [Authorize(Roles = "Admin")]
        public async Task<IActionResult> Get()
        {
            var lst = await service.GetAll();
            return Ok(lst);
        }

        // GET api/<QuestionController>/5
        [HttpGet("{id}")]
        public async Task<IActionResult> Get(int id)
        {
            var userId = GetUserId();

            var q= await service.GetById(id);
            //if (!User.IsInRole("Admin") && q.LevelId > user.CurrentLevel)
            //       return Forbid("You do not have access to this question.");
            return Ok(q);
        }
        private int GetUserId()
        {
            return int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)!.Value);
        }
        // POST api/<QuestionController>
        [HttpPost]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult> Post([FromForm] QuestionDto value)
        {
            var v = await service.Add(value);
            return CreatedAtAction(nameof(Get), new { id = v.QuestionId }, v);
        }

        // PUT api/<QuestionController>/5
        [HttpPut("{id}")]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult> Put(int id, [FromBody] QuestionDto value)
        {
            var updatedQuestion = await service.Update(id, value);
            return Ok(updatedQuestion);
        }

        // DELETE api/<QuestionController>/5
        [HttpDelete("{id}")]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult> Delete(int id)
        {
            await service.Delete(id);
            return NoContent();
        }
    }
}
