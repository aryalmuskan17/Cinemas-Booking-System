using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;
using System.Configuration; // <-- NEW: Added to access web.config connection strings
using Oracle.ManagedDataAccess.Client; // <-- NEW: Added to use the Managed Oracle Driver

namespace WebApplication_FYP
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Code that runs on application startup
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);

            // --- START: NEW CONNECTION TEST CODE ---
            TestDatabaseConnection();
            // --- END: NEW CONNECTION TEST CODE ---
        }

        // -----------------------------------------------------------------------------------
        // NEW METHOD: Tests the connection using the Managed Driver from web.config
        // -----------------------------------------------------------------------------------
        private void TestDatabaseConnection()
        {
            // 1. Retrieve the connection string by its name
            string connectionString = ConfigurationManager.ConnectionStrings["MyOracleConnection"].ConnectionString;

            // 2. Open the connection and test it
            using (OracleConnection conn = new OracleConnection(connectionString))
            {
                try
                {
                    conn.Open();
                    // SUCCESS: Write to the Output window in Visual Studio
                    System.Diagnostics.Debug.WriteLine("--- ORACLE CONNECTION TEST: SUCCESS ---");
                    System.Diagnostics.Debug.WriteLine("Connected to Oracle XE using Managed ODP.NET (ARM Architecture Issue Resolved).");
                }
                catch (Exception ex)
                {
                    // FAILURE: Write error to the Output window in Visual Studio
                    System.Diagnostics.Debug.WriteLine("!!! ORACLE CONNECTION TEST: FAILURE !!!");
                    System.Diagnostics.Debug.WriteLine($"Error using Managed ODP.NET: {ex.Message}");
                    // Optionally, stop the application if the database is essential
                    // throw new Exception("Database connection failed on startup.", ex); 
                }
            }
        }
    }
}