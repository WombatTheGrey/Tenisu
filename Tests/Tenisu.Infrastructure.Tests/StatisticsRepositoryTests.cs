using NUnit.Framework;
using Tenisu.Domain.Entities;
using Tenisu.Domain.Interfaces;
using Tenisu.Infrastructure.Repositories;

namespace Tenisu.Infrastructure.Tests
{
    public class StatisticsRepositoryTests : BaseRepositoryTests
    {
        private IStatisticsRepository _target;

        [SetUp]
        public async Task SetUp()
        {
            _target = new StatisticsRepository(DbContext);
        }

        [Test]
        public async Task GetAverageIMCAsync_ReturnsExceptedValue()
        {
            var result = await _target.GetAverageIMCAsync(CancellationToken);
            Assert.That(result, Is.EqualTo(23.35).Within(0.01));
        }

        [Test]
        public async Task GetMedianPlayerHeight_ReturnsExpectedValue()
        {
            var result = await _target.GetMedianPlayerHeightAsync(CancellationToken);
            Assert.That(result, Is.EqualTo(185));
        }

        [Test]
        public async Task GetMostSuccessfulCountryAsync_ReturnsExpectedValue()
        {
            var result = await _target.GetMostSuccessfulCountryAsync(CancellationToken);
            Assert.That(result.Code, Is.EqualTo("SRB"));
        }
    }
}
