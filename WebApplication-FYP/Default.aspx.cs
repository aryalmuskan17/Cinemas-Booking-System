using System;
using System.Collections.Generic;
using System.Configuration;
using System.Web.UI;
using Oracle.ManagedDataAccess.Client;

namespace WebApplication_FYP
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyOracleConnection"].ConnectionString;

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();

                // Tickets Sold Per Movie
                string sqlTickets = @"
                    SELECT M.MOVIE_TITLE, COUNT(T.TICKET_ID) TOTAL
                    FROM MOVIE M
                    LEFT JOIN SHOWTIME S ON M.MOVIE_ID = S.MOVIE_ID
                    LEFT JOIN BOOKING B ON S.SHOW_ID = B.SHOW_ID
                    LEFT JOIN TICKET T ON B.BOOKING_ID = T.BOOKING_ID
                    GROUP BY M.MOVIE_TITLE
                    ORDER BY M.MOVIE_TITLE";

                using (OracleCommand cmd = new OracleCommand(sqlTickets, conn))
                using (OracleDataReader dr = cmd.ExecuteReader())
                {
                    List<string> names = new List<string>();
                    List<string> counts = new List<string>();

                    while (dr.Read())
                    {
                        names.Add(dr["MOVIE_TITLE"].ToString());
                        counts.Add(dr["TOTAL"].ToString());
                    }

                    hfMovieNames.Value = string.Join(",", names);
                    hfTicketCounts.Value = string.Join(",", counts);
                }

                // Movies By Genre
                string sqlGenre = "SELECT GENRE, COUNT(*) GCOUNT FROM MOVIE GROUP BY GENRE";

                using (OracleCommand cmd = new OracleCommand(sqlGenre, conn))
                using (OracleDataReader dr = cmd.ExecuteReader())
                {
                    List<string> genres = new List<string>();
                    List<string> counts = new List<string>();

                    while (dr.Read())
                    {
                        genres.Add(dr["GENRE"].ToString());
                        counts.Add(dr["GCOUNT"].ToString());
                    }

                    hfGenres.Value = string.Join(",", genres);
                    hfGenreCounts.Value = string.Join(",", counts);
                }
            }
        }
    }
}