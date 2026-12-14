using Common;
using Common.Dto.Sessions;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Repository.Entities;
using Services.Interfaces;
using System.Security.Claims;
using System.Threading.Tasks;

// For more information on enabling Web API for empty projects, visit https://go.microsoft.com/fwlink/?LinkID=397860

namespace MyProject.Controllers
{
    [Authorize]
    [Route("api/[controller]")]
    [ApiController]
    public class SessionController : ControllerBase
    {
        private IConfiguration _configuration;
        private readonly IService<SessionDto> service;
        private readonly ISessionService sessionService;
        public SessionController(IService<SessionDto> service, ISessionService sessionService)
        {
            this.service = service;
            this.sessionService = sessionService;
        }
        // GET: api/<SessionController>
        [HttpGet]
        [Authorize(Roles = "Admin")]
        public async Task<IActionResult> Get()
        {
            var lst = await service.GetAll();
            return Ok(lst);
        }
        [HttpGet("my-sessions")]
        public async Task<IActionResult> GetMySessions()
        {
            var userId = GetUserId();
            return Ok(await sessionService.GetByUser(userId));
        }
        // GET api/<SessionController>/5
        [HttpGet("{id}")]
        public async Task<IActionResult> Get(int id)
        {
            var userId = GetUserId();

            var session = await service.GetById(id);

            if (session.UserId != userId)
                return Forbid();

            return Ok(session);
        }

        // POST api/<SessionController>
        [HttpPost]
        public async Task<IActionResult> Post([FromForm] SessionDto value)
        {
            var v = await service.Add(value);
            return CreatedAtAction(nameof(Get), new { id = v.SessionId }, v);

        }

        // PUT api/<SessionController>/5
        [HttpPut("{id}")]
        public async Task<IActionResult> Put(int id, [FromBody] SessionDto value)
        {
            var updatedSession = await service.Update(id, value);
            return Ok(updatedSession);
        }

        // DELETE api/<SessionController>/5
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
