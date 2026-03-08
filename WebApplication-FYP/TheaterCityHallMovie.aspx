<%@ Page Title="Theater Movie Report"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- PAGE HEADER -->
    <div style="margin-bottom:30px;">
        <h1>Theater Hall Movie Report</h1>
        <p style="color:#666;">
            View movie show schedules filtered by theater and hall.
        </p>
    </div>

    <!-- FILTER SECTION -->
    <div class="section-card">
        <h3 style="margin-bottom:20px;">Filter Criteria</h3>

        <div style="display:flex; flex-wrap:wrap; gap:20px; align-items:center;">

            <div>
                <asp:Label ID="lblTheater" runat="server"
                    Text="Select Theater:"
                    style="font-weight:600;"></asp:Label><br />

                <asp:DropDownList ID="ddlTheater" runat="server"
                    AutoPostBack="true"
                    OnSelectedIndexChanged="ddlTheater_SelectedIndexChanged"
                    style="min-width:250px;">
                </asp:DropDownList>
            </div>

            <div>
                <asp:Label ID="lblHall" runat="server"
                    Text="Select Hall:"
                    style="font-weight:600;"></asp:Label><br />

                <asp:DropDownList ID="ddlHall" runat="server"
                    AutoPostBack="true"
                    OnSelectedIndexChanged="ddlHall_SelectedIndexChanged"
                    style="min-width:250px;">
                </asp:DropDownList>
            </div>

        </div>
    </div>

    <!-- REPORT RESULT -->
    <div class="section-card" style="margin-top:40px;">
        <h3 style="margin-bottom:20px;">Showtime Records</h3>

        <asp:GridView ID="GridViewShows" runat="server"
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
                LoadTheaters();
            }
        }

        private void LoadTheaters()
        {
            using (Oracle.ManagedDataAccess.Client.OracleConnection conn =
                new Oracle.ManagedDataAccess.Client.OracleConnection(connStr))
            {
                conn.Open();

                var cmd = new Oracle.ManagedDataAccess.Client.OracleCommand(
                    "SELECT THEATER_ID, THEATER_NAME || ' - ' || THEATER_CITY AS THEATER_DISPLAY FROM THEATER ORDER BY THEATER_NAME", conn);

                var da = new Oracle.ManagedDataAccess.Client.OracleDataAdapter(cmd);
                var dt = new System.Data.DataTable();
                da.Fill(dt);

                ddlTheater.DataSource = dt;
                ddlTheater.DataTextField = "THEATER_DISPLAY";
                ddlTheater.DataValueField = "THEATER_ID";
                ddlTheater.DataBind();

                ddlTheater.Items.Insert(0,
                    new System.Web.UI.WebControls.ListItem("-- Select Theater --", "0"));
            }
        }

        protected void ddlTheater_SelectedIndexChanged(object sender, EventArgs e)
        {
            int theaterId = int.Parse(ddlTheater.SelectedValue);
            LoadHalls(theaterId);
        }

        private void LoadHalls(int theaterId)
        {
            ddlHall.Items.Clear();

            if (theaterId > 0)
            {
                using (Oracle.ManagedDataAccess.Client.OracleConnection conn =
                    new Oracle.ManagedDataAccess.Client.OracleConnection(connStr))
                {
                    conn.Open();

                    var cmd = new Oracle.ManagedDataAccess.Client.OracleCommand(
                        "SELECT HALL_ID, HALL_NAME FROM HALL WHERE THEATER_ID = :THEATER_ID ORDER BY HALL_NAME", conn);

                    cmd.Parameters.Add(
                        new Oracle.ManagedDataAccess.Client.OracleParameter("THEATER_ID", theaterId));

                    var da = new Oracle.ManagedDataAccess.Client.OracleDataAdapter(cmd);
                    var dt = new System.Data.DataTable();
                    da.Fill(dt);

                    ddlHall.DataSource = dt;
                    ddlHall.DataTextField = "HALL_NAME";
                    ddlHall.DataValueField = "HALL_ID";
                    ddlHall.DataBind();

                    ddlHall.Items.Insert(0,
                        new System.Web.UI.WebControls.ListItem("-- Select Hall --", "0"));
                }
            }
        }

        protected void ddlHall_SelectedIndexChanged(object sender, EventArgs e)
        {
            int hallId = int.Parse(ddlHall.SelectedValue);

            if (hallId > 0)
            {
                LoadShows(hallId);
            }
            else
            {
                GridViewShows.DataSource = null;
                GridViewShows.DataBind();
            }
        }

        private void LoadShows(int hallId)
        {
            using (Oracle.ManagedDataAccess.Client.OracleConnection conn =
                new Oracle.ManagedDataAccess.Client.OracleConnection(connStr))
            {
                conn.Open();

                var cmd = new Oracle.ManagedDataAccess.Client.OracleCommand(@"
                    SELECT S.SHOW_ID, M.MOVIE_TITLE,
                           S.SHOW_DATE, S.SHOW_TIME, S.TICKET_PRICE
                    FROM SHOWTIME S
                    JOIN MOVIE M ON S.MOVIE_ID = M.MOVIE_ID
                    WHERE S.HALL_ID = :HALL_ID
                    ORDER BY S.SHOW_DATE, S.SHOW_TIME", conn);

                cmd.Parameters.Add(
                    new Oracle.ManagedDataAccess.Client.OracleParameter("HALL_ID", hallId));

                var da = new Oracle.ManagedDataAccess.Client.OracleDataAdapter(cmd);
                var dt = new System.Data.DataTable();
                da.Fill(dt);

                GridViewShows.DataSource = dt;
                GridViewShows.DataBind();
            }
        }

    </script>

</asp:Content>