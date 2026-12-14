using Common;

namespace MyProject.Middleware
{
    /// <summary>
    /// טיפול מרכזי בשגיאות: מתרגם חריגה לקוד HTTP ולגוף תשובה אחיד { message }.
    /// </summary>
    public class ExceptionHandlingMiddleware
    {
        private readonly RequestDelegate _next;
        private readonly ILogger<ExceptionHandlingMiddleware> _logger;

        public ExceptionHandlingMiddleware(RequestDelegate next, ILogger<ExceptionHandlingMiddleware> logger)
        {
            _next = next;
            _logger = logger;
        }

        public async Task InvokeAsync(HttpContext context)
        {
            try
            {
                await _next(context);
            }
            catch (Exception ex)
            {
                var status = ex switch
                {
                    BadRequestException => StatusCodes.Status400BadRequest,
                    UnauthorizedException => StatusCodes.Status401Unauthorized,
                    ForbiddenException => StatusCodes.Status403Forbidden,
                    NotFoundException or KeyNotFoundException => StatusCodes.Status404NotFound,
                    _ => StatusCodes.Status500InternalServerError
                };

                if (status == StatusCodes.Status500InternalServerError)
                    _logger.LogError(ex, "Unhandled exception in {Method} {Path}",
                        context.Request.Method, context.Request.Path);

                // אם התשובה כבר החלה להישלח, אי אפשר לשנות אותה
                if (context.Response.HasStarted)
                    throw;

                // בשגיאת שרת לא חושפים ללקוח פרטים פנימיים
                var message = status == StatusCodes.Status500InternalServerError
                    ? "An error occurred while processing your request."
                    : ex.Message;

                context.Response.Clear();
                context.Response.StatusCode = status;
                await context.Response.WriteAsJsonAsync(new { message });
            }
        }
    }
}
