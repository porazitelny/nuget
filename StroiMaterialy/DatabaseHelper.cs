using System.Data.SqlClient;

namespace StroiMaterialy
{
    public static class DatabaseHelper
    {
        private static readonly string ConnectionString =
            @"Server=(localdb)\MSSQLLocalDB;Database=StroiMaterialy;Integrated Security=True;";

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(ConnectionString);
        }
    }
}
