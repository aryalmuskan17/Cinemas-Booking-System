<%@ Page Title="Movie Occupancy Report"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- PAGE HEADER -->
    <div style="margin-bottom:30px;">
        <h1>Movie Occupancy Report</h1>
        <p style="color:#666;">
            Displays top 3 hall occupancies for selected movie based on paid tickets.
        </p>
    </div>

    <!-- FILTER SECTION -->
    <div class="section-card">
        <h3 style="margin-bottom:20px;">Select Movie</h3>

        <div style="display:flex; align-items:center; gap:15px;">

            <asp:Label ID="lblMovie" runat="server"
                Text="Movie:"
                style="font-weight:600;"></asp:Label>

            <asp:DropDownList ID="ddlMovie" runat="server"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlMovie_SelectedIndexChanged"
                style="min-width:250px;">
            </asp:DropDownList>

        </div>
    </div>

    <!-- REPORT RESULT -->
    <div class="section-card" style="margin-top:40px;">
        <h3 style="margin-bottom:20px;">Top 3 Hall Occupancy</h3>

        <asp:GridView ID="GridViewOccupancy" runat="server"
            AutoGenerateColumns="True">
        </asp:GridView>
    </div>

    <!-- SERVER SCRIPT -->
    <script runat="server">

        string connStr = System.Configuration.ConfigurationManager
            .ConnectionStrings["MyOracleConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMovies();
            }
        }

        private void LoadMovies()
        {
            using (Oracle.ManagedDataAccess.Client.OracleConnection conn =
                new Oracle.ManagedDataAccess.Client.OracleConnection(connStr))
            {
                conn.Open();

                var cmd = new Oracle.ManagedDataAccess.Client.OracleCommand(
                    "SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE ORDER BY MOVIE_TITLE", conn);

                var da = new Oracle.ManagedDataAccess.Client.OracleDataAdapter(cmd);
                var dt = new System.Data.DataTable();
                da.Fill(dt);

                ddlMovie.DataSource = dt;
                ddlMovie.DataTextField = "MOVIE_TITLE";
                ddlMovie.DataValueField = "MOVIE_ID";
                ddlMovie.DataBind();

                ddlMovie.Items.Insert(0,
                    new System.Web.UI.WebControls.ListItem("-- Select Movie --", "0"));
            }
        }

        protected void ddlMovie_SelectedIndexChanged(object sender, EventArgs e)
        {
            int movieId = int.Parse(ddlMovie.SelectedValue);

            if (movieId > 0)
            {
                LoadOccupancy(movieId);
            }
            else
            {
                GridViewOccupancy.DataSource = null;
                GridViewOccupancy.DataBind();
            }
        }

        private void LoadOccupancy(int movieId)
        {
            using (Oracle.ManagedDataAccess.Client.OracleConnection conn =
                new Oracle.ManagedDataAccess.Client.OracleConnection(connStr))
            {
                conn.Open();

                var cmd = new Oracle.ManagedDataAccess.Client.OracleCommand(@"
                    SELECT * FROM (
                        SELECT 
                            T.THEATER_NAME || ' - ' || T.THEATER_CITY AS THEATER_CITY,
                            H.HALL_NAME,
                            COUNT(CASE WHEN TK.TICKET_STATUS = 'Paid' THEN 1 END) AS PAID_TICKETS,
                            H.HALL_CAPACITY,
                            ROUND(
                                COUNT(CASE WHEN TK.TICKET_STATUS = 'Paid' THEN 1 END)
                                / H.HALL_CAPACITY * 100, 2
                            ) AS OCCUPANCY_PERCENT
                        FROM SHOWTIME S
                        JOIN HALL H ON S.HALL_ID = H.HALL_ID
                        JOIN THEATER T ON H.THEATER_ID = T.THEATER_ID
                        LEFT JOIN BOOKING B ON S.SHOW_ID = B.SHOW_ID
                        LEFT JOIN TICKET TK ON B.BOOKING_ID = TK.BOOKING_ID
                        WHERE S.MOVIE_ID = :MOVIE_ID
                        GROUP BY T.THEATER_NAME, T.THEATER_CITY,
                                 H.HALL_NAME, H.HALL_CAPACITY
                        ORDER BY OCCUPANCY_PERCENT DESC
                    ) WHERE ROWNUM <= 3
                ", conn);

                cmd.Parameters.Add(
                    new Oracle.ManagedDataAccess.Client.OracleParameter("MOVIE_ID", movieId));

                var da = new Oracle.ManagedDataAccess.Client.OracleDataAdapter(cmd);
                var dt = new System.Data.DataTable();
                da.Fill(dt);

                GridViewOccupancy.DataSource = dt;
                GridViewOccupancy.DataBind();
            }
        }

    </script>

</asp:Content>