using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Text;
using static System.Collections.Specialized.BitVector32;

namespace Common.Dto.UserProgress
{
    public class UserAnswerDto
    {
        public int? AnswerRecordId { get; set; }
        public int? AnswerId { get; set; }
        [Required(ErrorMessage = "This field is required")]

        public int UserId { get; set; }
        [Required(ErrorMessage = "This field is required")]

        public int QuestionId { get; set; }
        [Required(ErrorMessage = "This field is required")]

        public int SessionId { get; set; }

        [Required(ErrorMessage = "This field is required")]
        public string UserAnswerText { get; set; }

        public bool? IsCorrect { get; set; }
        public int? SelectedOptionId { get; set; }
        public List<int>? SelectedOptionIds { get; set; }

        public string? QuestionText { get; set; }
        public string? CorrectAnswerText { get; set; }
        public string? SkillName { get; set; }
        public DateTime? AnsweredAt { get; set; }
    }
}
