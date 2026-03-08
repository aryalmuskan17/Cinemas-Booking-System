using System;
using System.Configuration;
using System.Web.UI;
using Oracle.ManagedDataAccess.Client;

namespace WebApplication_FYP
{
    public partial class TicketDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RunAutoCancellation();
        }

        private void RunAutoCancellation()
        {
            string connStr = ConfigurationManager
                             .ConnectionStrings["MyOracleConnection"]
                             .ConnectionString;

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();

                string sql = @"
                UPDATE BOOKING B
                SET B.BOOKING_STATUS = 'Cancelled'
                WHERE B.BOOKING_STATUS = 'Pending'
                AND (
                    SELECT 
                        S.SHOW_DATE
                        + (TO_DATE(S.SHOW_TIME, 'HH:MI AM') 
                           - TRUNC(TO_DATE(S.SHOW_TIME, 'HH:MI AM')))
                    FROM SHOWTIME S
                    WHERE S.SHOW_ID = B.SHOW_ID
                ) - (1/24) <= SYSDATE";

                using (OracleCommand cmd = new OracleCommand(sql, conn))
                {
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}