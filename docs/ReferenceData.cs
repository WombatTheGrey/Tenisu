using Microsoft.EntityFrameworkCore;
using Tenisu.Domain.Entities;

namespace Tenisu.Infrastructure.Seeding;

/// <summary>
/// Reference data declared with HasData. EF Core turns these rows into
/// InsertData calls in the next migration, so they run only through the
/// migration bundle, never at application startup.
/// Changing a value here needs a new migration (dotnet ef migrations add).
/// Values were copied from InitialData.json, which the app no longer reads.
/// </summary>
internal static class ReferenceData
{
    private const string ResourcesBaseUrl = "https://tenisu.latelier.co/resources/";

    public static void Seed(ModelBuilder modelBuilder)
    {
        // Countries first: players reference them through CountryCode.
        SeedCountries(modelBuilder);
        SeedPlayers(modelBuilder);
    }

    private static void SeedCountries(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Country>().HasData(
            new { Code = "SRB", Picture = new Uri(ResourcesBaseUrl + "Serbie.png") },
            new { Code = "USA", Picture = new Uri(ResourcesBaseUrl + "USA.png") },
            new { Code = "SUI", Picture = new Uri(ResourcesBaseUrl + "Suisse.png") },
            new { Code = "ESP", Picture = new Uri(ResourcesBaseUrl + "Espagne.png") }
        );
    }

    private static void SeedPlayers(ModelBuilder modelBuilder)
    {
        // Players. CountryCode is the shadow foreign key created by the
        // Player -> Country relationship; it is not a property of the class.
        modelBuilder.Entity<Player>().HasData(
            new
            {
                Id = 52,
                FirstName = "Novak",
                LastName = "Djokovic",
                Sex = Sex.M,
                CountryCode = "SRB",
                Picture = new Uri(ResourcesBaseUrl + "Djokovic.png")
            },
            new
            {
                Id = 95,
                FirstName = "Venus",
                LastName = "Williams",
                Sex = Sex.F,
                CountryCode = "USA",
                Picture = new Uri(ResourcesBaseUrl + "Venus.webp")
            },
            new
            {
                Id = 65,
                FirstName = "Stan",
                LastName = "Wawrinka",
                Sex = Sex.M,
                CountryCode = "SUI",
                Picture = new Uri(ResourcesBaseUrl + "Wawrinka.png")
            },
            new
            {
                Id = 102,
                FirstName = "Serena",
                LastName = "Williams",
                Sex = Sex.F,
                CountryCode = "USA",
                Picture = new Uri(ResourcesBaseUrl + "Serena.png")
            },
            new
            {
                Id = 17,
                FirstName = "Rafael",
                LastName = "Nadal",
                Sex = Sex.M,
                CountryCode = "ESP",
                Picture = new Uri(ResourcesBaseUrl + "Nadal.png")
            }
        );

        // Player.Data is an owned type stored in the Players table (Data_Rank...).
        // PlayerId is the shadow foreign key of the owned type: it must match Id above.
        modelBuilder.Entity<Player>().OwnsOne(p => p.Data).HasData(
            new { PlayerId = 52, Rank = 2, Points = 2542, Weight = 80000, Height = 188, Age = 31, Last = new[] { 1, 1, 1, 1, 1 } },
            new { PlayerId = 95, Rank = 52, Points = 1105, Weight = 74000, Height = 185, Age = 38, Last = new[] { 0, 1, 0, 0, 1 } },
            new { PlayerId = 65, Rank = 21, Points = 1784, Weight = 81000, Height = 183, Age = 33, Last = new[] { 1, 1, 1, 0, 1 } },
            new { PlayerId = 102, Rank = 10, Points = 3521, Weight = 72000, Height = 175, Age = 37, Last = new[] { 0, 1, 1, 1, 0 } },
            new { PlayerId = 17, Rank = 1, Points = 1982, Weight = 85000, Height = 185, Age = 33, Last = new[] { 1, 0, 0, 0, 1 } }
        );
    }
}
