using AutoMapper;
using DataContext.model;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.FileProviders;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi;
using Microsoft.OpenApi.Models;
using MyProject.Middleware;
using Repository.Interfaces;
using Services.Interfaces;
using Services.Services;
using System.Text;

namespace MyProject
{
    public class Program
    {
        public static void Main(string[] args)
        {
            // Some hosts (IIS) start the process elsewhere; settings and image folders are resolved from the current directory
            if ((Environment.GetEnvironmentVariable("ASPNETCORE_ENVIRONMENT") ?? "Production") == "Production")
                Directory.SetCurrentDirectory(AppContext.BaseDirectory);

            var builder = WebApplication.CreateBuilder(args);

            Directory.CreateDirectory("ProfileImages");
            Directory.CreateDirectory("QuestionImages");

            var connection = builder.Configuration.GetConnectionString("DefaultConnection");

            builder.Services.AddControllers();
            builder.Services.AddEndpointsApiExplorer();

            // Swagger + Bearer
            builder.Services.AddSwaggerGen(c =>
            {
                c.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
                {
                    Name = "Authorization",
                    Type = SecuritySchemeType.Http,
                    Scheme = "bearer",
                    BearerFormat = "JWT",
                    In = ParameterLocation.Header
                });

                c.AddSecurityRequirement(new OpenApiSecurityRequirement
                {
                    [new OpenApiSecurityScheme
                    {
                        Reference = new OpenApiReference
                        {
                            Type = ReferenceType.SecurityScheme,
                            Id = "Bearer"
                        }
                    }] = new string[] { }
                });
            });

            builder.Services.AddHttpClient();

            builder.Services.AddScoped<IContext>(provider => new GlottieContext(connection));
            builder.Services.AddSingleton<IChatService, ChatService>();
            builder.Services.AddAutoMapper(typeof(MapperProfile));
            builder.Services.AddHostedService<HeartResetWorker>();

            //var provider = builder.Services.BuildServiceProvider();
            //var mapper = provider.GetRequiredService<IMapper>();
            //mapper.ConfigurationProvider.AssertConfigurationIsValid();

            builder.Services.AddServices();
            builder.Services.AddMemoryCache();


            // Authentication - JWT
            builder.Services
                .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
                .AddJwtBearer(options =>
                {
                    options.TokenValidationParameters = new TokenValidationParameters
                    {
                        ValidateIssuer = false,
                        ValidateAudience = false,
                        ValidateIssuerSigningKey = true,
                        IssuerSigningKey =
                            new SymmetricSecurityKey(
                                Encoding.UTF8.GetBytes(
                                    builder.Configuration["Jwt:Key"]!
                                )
                            )
                    };
                });

            
            builder.Services.AddCors(options =>
            {
                options.AddPolicy("AllowReact", policy =>
                {
                    policy
                        .WithOrigins(
                            "http://localhost:5173",
                            "https://localhost:5173"
                        )
                        .AllowAnyHeader()
                        .AllowAnyMethod()
                        .AllowCredentials();
                });
            });

            var app = builder.Build();

            // Apply EF Core migrations on startup so a fresh database (e.g. in Docker) is created automatically
            using (var migrationContext = new GlottieContext(connection!))
            {
                migrationContext.Database.Migrate();
            }

            app.UseMiddleware<ExceptionHandlingMiddleware>();

            if (app.Environment.IsDevelopment())
            {
                app.UseSwagger();
                app.UseSwaggerUI();
            }

            app.UseHttpsRedirection();

            // In production the React build is served from wwwroot
            app.UseDefaultFiles();
            app.UseStaticFiles(); 

            app.UseStaticFiles(new StaticFileOptions
            {
                FileProvider = new PhysicalFileProvider(
                    Path.Combine(Directory.GetCurrentDirectory(), "ProfileImages")),
                RequestPath = "/ProfileImages"
            });

            app.UseCors("AllowReact");

            app.UseAuthentication();
            app.UseAuthorization();

            app.MapControllers();
            // React Router paths (/progress, /profile...) load the app
            app.MapFallbackToFile("index.html");

            app.Run();
        }
    }
}