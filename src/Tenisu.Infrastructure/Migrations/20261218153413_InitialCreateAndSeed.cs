using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace Tenisu.Infrastructure.Migrations
{
    /// <inheritdoc />
    public partial class InitialCreateAndSeed : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "Countries",
                columns: table => new
                {
                    Code = table.Column<string>(type: "nvarchar(3)", maxLength: 3, nullable: false),
                    Picture = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Countries", x => x.Code);
                });

            migrationBuilder.CreateTable(
                name: "Players",
                columns: table => new
                {
                    Id = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    FirstName = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: false),
                    LastName = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: false),
                    Sex = table.Column<string>(type: "nvarchar(450)", nullable: false),
                    CountryCode = table.Column<string>(type: "nvarchar(3)", nullable: false),
                    Picture = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Data_Rank = table.Column<int>(type: "int", nullable: false),
                    Data_Points = table.Column<int>(type: "int", nullable: false),
                    Data_Weight = table.Column<int>(type: "int", nullable: false),
                    Data_Height = table.Column<int>(type: "int", nullable: false),
                    Data_Age = table.Column<int>(type: "int", nullable: false),
                    Data_Last = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Players", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Players_Countries_CountryCode",
                        column: x => x.CountryCode,
                        principalTable: "Countries",
                        principalColumn: "Code",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.InsertData(
                table: "Countries",
                columns: new[] { "Code", "Picture" },
                values: new object[,]
                {
                    { "ESP", "https://tenisu.latelier.co/resources/Espagne.png" },
                    { "SRB", "https://tenisu.latelier.co/resources/Serbie.png" },
                    { "SUI", "https://tenisu.latelier.co/resources/Suisse.png" },
                    { "USA", "https://tenisu.latelier.co/resources/USA.png" }
                });

            migrationBuilder.InsertData(
                table: "Players",
                columns: new[] { "Id", "Data_Age", "Data_Height", "Data_Last", "Data_Points", "Data_Rank", "Data_Weight", "CountryCode", "FirstName", "LastName", "Picture", "Sex" },
                values: new object[,]
                {
                    { 17, 33, 185, "[1,0,0,0,1]", 1982, 1, 85000, "ESP", "Rafael", "Nadal", "https://tenisu.latelier.co/resources/Nadal.png", "M" },
                    { 52, 31, 188, "[1,1,1,1,1]", 2542, 2, 80000, "SRB", "Novak", "Djokovic", "https://tenisu.latelier.co/resources/Djokovic.png", "M" },
                    { 65, 33, 183, "[1,1,1,0,1]", 1784, 21, 81000, "SUI", "Stan", "Wawrinka", "https://tenisu.latelier.co/resources/Wawrinka.png", "M" },
                    { 95, 38, 185, "[0,1,0,0,1]", 1105, 52, 74000, "USA", "Venus", "Williams", "https://tenisu.latelier.co/resources/Venus.webp", "F" },
                    { 102, 37, 175, "[0,1,1,1,0]", 3521, 10, 72000, "USA", "Serena", "Williams", "https://tenisu.latelier.co/resources/Serena.png", "F" }
                });

            migrationBuilder.CreateIndex(
                name: "IX_Players_CountryCode",
                table: "Players",
                column: "CountryCode");

            migrationBuilder.CreateIndex(
                name: "IX_Players_Data_Rank",
                table: "Players",
                column: "Data_Rank",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_Players_FirstName_LastName_Sex",
                table: "Players",
                columns: new[] { "FirstName", "LastName", "Sex" },
                unique: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "Players");

            migrationBuilder.DropTable(
                name: "Countries");
        }
    }
}
