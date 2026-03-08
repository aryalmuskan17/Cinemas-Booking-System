<%@ Page Title="User Ticket Report"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- PAGE HEADER -->
    <div style="margin-bottom:30px;">
        <h1>User Ticket Report</h1>
        <p style="color:#666;">
            Displays user ticket history for the last 6 months.
        </p>
    </div>

    <!-- FILTER SECTION -->
    <div class="section-card">
        <h3 style="margin-bottom:20px;">Filter by User</h3>

        <div style="display:flex; align-items:center; gap:15px;">

            <asp:Label ID="lblUser" runat="server" Text="Select User:" 
                style="font-weight:600;"></asp:Label>

            <asp:DropDownList ID="ddlUsers" runat="server"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlUsers_SelectedIndexChanged"
                style="min-width:250px;">
            </asp:DropDownList>

        </div>
    </div>

    <!-- REPORT RESULT -->
    <div class="section-card" style="margin-top:40px;">
        <h3 style="margin-bottom:20px;">Ticket Records</h3>

        <asp:GridView ID="GridViewUserTickets" runat="server"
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
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            using (Oracle.ManagedDataAccess.Client.OracleConnection conn =
                new Oracle.ManagedDataAccess.Client.OracleConnection(connStr))
            {
                conn.Open();
                var cmd = new Oracle.ManagedDataAccess.Client.OracleCommand(
                    "SELECT USER_ID, USER_NAME FROM USER_DETAILS ORDER BY USER_NAME", conn);

                var da = new Oracle.ManagedDataAccess.Client.OracleDataAdapter(cmd);
                var dt = new System.Data.DataTable();
                da.Fill(dt);

                ddlUsers.DataSource = dt;
                ddlUsers.DataTextField = "USER_NAME";
                ddlUsers.DataValueField = "USER_ID";
                ddlUsers.DataBind();

                ddlUsers.Items.Insert(0,
                    new System.Web.UI.WebControls.ListItem("-- Select User --", "0"));
            }
        }

        protected void ddlUsers_SelectedIndexChanged(object sender, EventArgs e)
        {
            int userId = int.Parse(ddlUsers.SelectedValue);

            if (userId > 0)
            {
                LoadUserTickets(userId);
            }
            else
            {
                GridViewUserTickets.DataSource = null;
                GridViewUserTickets.DataBind();
            }
        }

        private void LoadUserTickets(int userId)
        {
            using (Oracle.ManagedDataAccess.Client.OracleConnection conn =
                new Oracle.ManagedDataAccess.Client.OracleConnection(connStr))
            {
                conn.Open();

                var cmd = new Oracle.ManagedDataAccess.Client.OracleCommand(@"
                    SELECT T.TICKET_ID, B.BOOKING_ID, S.SHOW_ID,
                           M.MOVIE_TITLE, H.HALL_NAME,
                           T.TICKET_STATUS, B.BOOKING_DATE
                    FROM TICKET T
                    JOIN BOOKING B ON T.BOOKING_ID = B.BOOKING_ID
                    JOIN SHOWTIME S ON B.SHOW_ID = S.SHOW_ID
                    JOIN MOVIE M ON S.MOVIE_ID = M.MOVIE_ID
                    JOIN HALL H ON S.HALL_ID = H.HALL_ID
                    WHERE B.USER_ID = :USER_ID
                      AND B.BOOKING_DATE >= ADD_MONTHS(SYSDATE, -6)
                    ORDER BY B.BOOKING_DATE DESC", conn);

                cmd.Parameters.Add(
                    new Oracle.ManagedDataAccess.Client.OracleParameter("USER_ID", userId));

                var da = new Oracle.ManagedDataAccess.Client.OracleDataAdapter(cmd);
                var dt = new System.Data.DataTable();
                da.Fill(dt);

                GridViewUserTickets.DataSource = dt;
                GridViewUserTickets.DataBind();
            }
        }

    </script>

</asp:Content>