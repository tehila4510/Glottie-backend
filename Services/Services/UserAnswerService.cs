using AutoMapper;
using Common;
using Common.Dto.Questions;
using Common.Dto.UserProgress;
using Common.Enums;
using Common.StaticData;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Caching.Memory;
using Repository.Entities;
using Repository.Interfaces;
using Services.Interfaces;

namespace Services.Services
{
    public class UserAnswerService : IService<UserAnswerDto>, IAnswerService
    {
        private readonly IRepository<UserAnswer> repository;
        private readonly IRepository<Question> questionRepository;
        private readonly IMemoryCache _cache;
        private readonly IMapper mapper;
        public UserAnswerService(IRepository<UserAnswer> repository, IRepository<Question> questionRepository, IMemoryCache cache, IMapper mapper)
        {
            this.repository = repository;
            this.questionRepository = questionRepository;
            this._cache = cache;
            this.mapper = mapper;
        }
        #region CRUD Methods
        public async Task<UserAnswerDto> Add(UserAnswerDto item)
        {
            var ua = await repository.AddItem(mapper.Map<UserAnswer>(item));
            return mapper.Map<UserAnswerDto>(ua);
        }

        public async Task Delete(int id)
        {
            var ua = await repository.GetById(id);
            if (ua == null)
            {
                throw new KeyNotFoundException($"UserAnswer with id {id} not found");
            }
            await repository.DeleteItem(id);
        }

        public async Task<List<UserAnswerDto>> GetAll()
        {
            var ua = await repository.GetAll();
            if (ua == null || ua.Count == 0)
                throw new NotFoundException("No user answers found");
            return mapper.Map<List<UserAnswerDto>>(ua);
        }
        public async Task<List<UserAnswerDto>> GetByUser(int userId)
        {
            var answers = await repository.GetByCondition(s => s.UserId == userId)
                 .Include(a => a.Question)
            .ThenInclude(q => q.Options)
        .ToListAsync();

            if (answers == null || answers.Count == 0)
                return null;
            return answers.Select(a => new UserAnswerDto
            {
                AnswerId = a.AnswerId,
                UserId = a.UserId,
                QuestionId = a.QuestionId,
                SessionId = a.SessionId,
                UserAnswerText = a.UserAnswerText,
                IsCorrect = a.IsCorrect,
                AnsweredAt = a.AnsweredAt,
                QuestionText = a.Question?.QuestionText,
                SkillName = Skill.AllSkills.TryGetValue(a.Question?.SkillId ?? 0, out var s) ? s.Name : "Unknown",
                CorrectAnswerText = a.Question?.Options?.FirstOrDefault(o => o.IsCorrect)?.OptionText
            }).ToList();
        }
        public async Task<UserAnswerDto> GetById(int id)
        {
            var ua = await repository.GetById(id);
            if (ua == null)
                throw new KeyNotFoundException($"UserAnswer with id {id} not found");
            return mapper.Map<UserAnswerDto>(ua);
        }

        public async Task<UserAnswerDto> Update(int id, UserAnswerDto item)
        {
            var existingUa = await repository.GetById(id);
            if (existingUa == null)
                throw new KeyNotFoundException($"UserAnswer with id {id} not found");
            var ua = await repository.UpdateItem(id, mapper.Map<UserAnswer>(item));
            return mapper.Map<UserAnswerDto>(ua);
        }
        #endregion


        //--------------ALGORITHM-------------

        public async Task<QuestionReviewDto> SubmitAnswer(int userId, UserAnswerDto dto)
        {
            if (dto.UserId != userId)
                throw new ForbiddenException("You cannot submit an answer for another user.");

            var answer = await repository.GetById(dto.AnswerRecordId ?? 0);
            if (answer == null)
                throw new KeyNotFoundException("Answer record not found");

            var question = await questionRepository.GetById(dto.QuestionId);
            if (question == null)
                throw new KeyNotFoundException("Question not found");

            var answeredAt = DateTime.UtcNow;
            answer.TimeToAnswerMs = answeredAt - answer.AnsweredAt.Value;
            answer.UserId = userId;
            answer.QuestionId = dto.QuestionId;
            answer.SessionId = dto.SessionId;

            answer.UserAnswerText = (dto.SelectedOptionId > 0)
    ? question.Options.FirstOrDefault(o => o.OptionId == dto.SelectedOptionId)?.OptionText ?? dto.UserAnswerText
    : dto.UserAnswerText;
            answer.IsCorrect = CheckAnswer(question, dto);
            await repository.UpdateItem(answer.AnswerId, answer);

            // עדכון קאש
            var userAnswers = await GetUserAnswersFromCache(userId);
            var existing = userAnswers.FirstOrDefault(a => a.AnswerId == answer.AnswerId);
            if (existing != null) userAnswers.Remove(existing);
            userAnswers.Add(answer);
            _cache.Set($"UserAnswers_{userId}", userAnswers, TimeSpan.FromMinutes(30));

            var correctOptions = question.Options.Where(o => o.IsCorrect).ToList();

            return new QuestionReviewDto
            {
                IsCorrect = answer.IsCorrect,
                FeedbackMessage = answer.IsCorrect ? GetEncouragementMessage() : null,
                CorrectAnswerText = answer.IsCorrect ? null : BuildCorrectAnswerText(question),
                CorrectOptionIds = correctOptions.Select(o => o.OptionId).ToList()
            };
        }


        #region Helper Methods
        private string GetEncouragementMessage()
        {
            var messages = new[]
            {
              "Keep it up!",
              "Excellent work!",
              "You're doing great!",
              "Perfect, you nailed it!",
              "Well done!"
          };
            return messages[Random.Shared.Next(messages.Length)];
        }

        // Plain answer text only - the client decides how to present it.
        private string BuildCorrectAnswerText(Question question)
        {
            var correct = question.Options.Where(o => o.IsCorrect).Select(o => o.OptionText).ToList();
            if (question.HasQuestionType(QuestionTypeEnum.MultipleAnswer))
                return string.Join(", ", correct);

            var text = correct.FirstOrDefault() ?? string.Empty;

            // Old ordering data is stored as "The / team / fixed / it"
            return text.Replace(" / ", " ");
        }

        private async Task<List<UserAnswer>> GetUserAnswersFromCache(int userId)
        {
            string cacheKey = $"UserAnswers_{userId}";
            if (!_cache.TryGetValue(cacheKey, out List<UserAnswer> userAnswers))
            {
                userAnswers = await repository
                    .GetByCondition(a => a.UserId == userId)
                    .ToListAsync();

                _cache.Set(cacheKey, userAnswers, TimeSpan.FromMinutes(30));
            }
            return userAnswers;
        }

        private bool CheckAnswer(Question question, UserAnswerDto dto)
        {
            if (question.HasQuestionType(QuestionTypeEnum.MultipleAnswer))
            {
                var expected = question.Options.Where(o => o.IsCorrect).Select(o => o.OptionId).ToHashSet();
                return dto.SelectedOptionIds != null && expected.SetEquals(dto.SelectedOptionIds);
            }

            var selected = question.Options.FirstOrDefault(o => o.OptionId == dto.SelectedOptionId);
            if (selected != null)
                return selected.IsCorrect;

            var answerText = NormalizeText(dto.UserAnswerText);
            return question.Options.Any(o => o.IsCorrect && NormalizeText(o.OptionText) == answerText);
        }

        // Punctuation, casing and extra spaces never make an answer wrong.
        private string NormalizeText(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return string.Empty;

            var cleaned = text.ToLowerInvariant().Replace('\u2019', '\'').Replace('\u2018', '\'');
            cleaned = System.Text.RegularExpressions.Regex.Replace(cleaned, @"[.,!?;:""()\[\]/\-]+", " ");
            return System.Text.RegularExpressions.Regex.Replace(cleaned, @"\s+", " ").Trim();
        }

        #endregion
    }
}
