using Common;
using Microsoft.AspNetCore.Http;
using Services.Interfaces;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Services.Services
{
    public class FileService : IFileService
    {
        private static readonly string[] AllowedExtensions = { ".jpg", ".jpeg", ".png", ".gif", ".webp" };
        private const long MaxFileSize = 5 * 1024 * 1024;

        public async Task<string> SaveFileAsync(IFormFile file)
        {
            // Files are served from the site's own origin, so only images may be stored
            var extension = Path.GetExtension(file.FileName).ToLowerInvariant();
            if (!AllowedExtensions.Contains(extension))
                throw new BadRequestException("Only image files (jpg, png, gif, webp) are allowed");
            if (file.Length > MaxFileSize)
                throw new BadRequestException("The image must be smaller than 5MB");

            var fileName = Guid.NewGuid() + extension;
            var path = Path.Combine(Environment.CurrentDirectory, "ProfileImages", fileName);

            using var stream = new FileStream(path, FileMode.Create);
            await file.CopyToAsync(stream);

            return fileName;
        }
    }
}
