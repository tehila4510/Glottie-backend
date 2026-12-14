using Common;
using Common.Dto.UserProgress;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Services.Interfaces;
using Services.Services;
using System.Security.Claims;
using System.Threading.Tasks;

// For more information on enabling Web API for empty projects, visit https://go.microsoft.com/fwlink/?LinkID=397860

namespace MyProject.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class UserAnswerController : ControllerBase
    {

        private readonly IService<UserAnswerDto> service;
        private readonly IAnswerService answerService;
        public UserAnswerController(IService<UserAnswerDto> service, IAnswerService answerService)
        {
            this.service = service;
            this.answerService = answerService;
        }

        // GET: api/<UserAnswerController>
        [HttpGet]
        [Authorize(Roles = "Admin")]

        public async Task<IActionResult>  Get()
        {
            var lst = await service.GetAll();
            return Ok(lst);
        }
        [HttpGet("my-answers")]
        public async Task<IActionResult> GetMyAnswers()
        {
            var userId = GetUserId();
            return Ok(await answerService.GetByUser(userId));
        }
        // GET api/<UserAnswerController>/5
        [HttpGet("{id}")]
        public async Task<IActionResult> Get(int id)
        {
            var ua = await service.GetById(id);
            return Ok(ua);
        }

        // POST api/<UserAnswerController>
        [HttpPost]
        public async Task<IActionResult> Post([FromForm] UserAnswerDto value)
        {
            //יש מה להוסיף פה
            var v = await service.Add(value);
            return CreatedAtAction(nameof(Get), new { id = v.AnswerId }, v);
        }

        // PUT api/<UserAnswerController>/5
        [HttpPut("{id}")]
        public async Task<IActionResult> Put(int id, [FromBody] UserAnswerDto value)
        {
            var update= await service.Update(id, value);
             return Ok(update);
        }

        // DELETE api/<UserAnswerController>/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            await service.Delete(id);
            return NoContent();
        }

        private int GetUserId()
        {
            return int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)!.Value);
        }
    }
}
