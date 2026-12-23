using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;

namespace Tenisu.Infrastructure.Context
{
    internal class TenisuDbContextFactory : IDesignTimeDbContextFactory<TenisuDbContext>
    {
        public TenisuDbContext CreateDbContext(string[] args)
        {
            var options = new DbContextOptionsBuilder<TenisuDbContext>()
                .UseSqlServer(sqlServerOptionsAction => sqlServerOptionsAction.EnableRetryOnFailure())
                .Options;

            return new TenisuDbContext(options);
        }
    }
}
