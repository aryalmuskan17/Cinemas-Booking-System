<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebApplication_FYP._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

<div style="text-align:center; margin-bottom:40px;">
    <h1 style="font-size:36px;">Cinema Management Dashboard</h1>
    <p style="color:#666; font-size:18px;">
        Manage movies, users, showtimes, tickets and view analytical reports.
    </p>
</div>

<h2 style="margin-bottom:20px;">Basic Management</h2>

<div style="display:flex; flex-wrap:wrap; gap:20px; margin-bottom:40px;">
    <div class="dashboard-card"><a href="UserDetails.aspx">User Management</a></div>
    <div class="dashboard-card"><a href="MovieDetails.aspx">Movie Management</a></div>
    <div class="dashboard-card"><a href="TheaterCityHall.aspx">Theater & Hall</a></div>
    <div class="dashboard-card"><a href="ShowtimeDetails.aspx">Showtime Management</a></div>
    <div class="dashboard-card"><a href="TicketDetails.aspx">Ticket Management</a></div>
</div>

<h2 style="margin-bottom:20px;">Reports & Analytics</h2>

<div style="display:flex; flex-wrap:wrap; gap:20px;">
    <div class="dashboard-card"><a href="UserTicketReport.aspx">User Ticket Report</a></div>
    <div class="dashboard-card"><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></div>
    <div class="dashboard-card"><a href="MovieOccupancyReport.aspx">Movie Occupancy Report</a></div>
</div>

<hr style="margin-top:50px;" />

<h2 style="margin-top:30px;">Visual Analytics</h2>

<div style="display:flex; flex-wrap:wrap; gap:40px; margin-bottom:50px;">
    
    <div style="flex:1; min-width:400px; background:#fff; padding:20px; border:1px solid #ddd; border-radius:8px;">
        <h3 style="text-align:center;">Tickets Sold Per Movie</h3>
        <canvas id="ticketsChart"></canvas>
    </div>

    <div style="flex:1; min-width:400px; background:#fff; padding:20px; border:1px solid #ddd; border-radius:8px;">
        <h3 style="text-align:center;">Movies By Genre</h3>
        <canvas id="genreChart"></canvas>
    </div>

</div>

<!-- Hidden Fields -->
<asp:HiddenField ID="hfMovieNames" runat="server" ClientIDMode="Static" />
<asp:HiddenField ID="hfTicketCounts" runat="server" ClientIDMode="Static" />
<asp:HiddenField ID="hfGenres" runat="server" ClientIDMode="Static" />
<asp:HiddenField ID="hfGenreCounts" runat="server" ClientIDMode="Static" />

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>

    document.addEventListener("DOMContentLoaded", function () {

        const movieRaw = document.getElementById("hfMovieNames").value;
        const ticketRaw = document.getElementById("hfTicketCounts").value;
        const genreRaw = document.getElementById("hfGenres").value;
        const genreCountRaw = document.getElementById("hfGenreCounts").value;

        const movieLabels = movieRaw ? movieRaw.split(',') : [];
        const ticketData = ticketRaw ? ticketRaw.split(',').map(Number) : [];
        const genreLabels = genreRaw ? genreRaw.split(',') : [];
        const genreData = genreCountRaw ? genreCountRaw.split(',').map(Number) : [];

        // Bar Chart
        const ctxTickets = document.getElementById('ticketsChart');

        new Chart(ctxTickets, {
            type: 'bar',
            data: {
                labels: movieLabels,
                datasets: [{
                    label: 'Tickets Sold',
                    data: ticketData,
                    backgroundColor: 'rgba(54,162,235,0.6)',
                    borderColor: 'rgba(54,162,235,1)',
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });

        // Pie Chart
        const ctxGenre = document.getElementById('genreChart');

        new Chart(ctxGenre, {
            type: 'pie',
            data: {
                labels: genreLabels,
                datasets: [{
                    data: genreData,
                    backgroundColor: [
                        '#FF6384', '#36A2EB', '#FFCE56', '#4BC0C0', '#9966FF', '#FF9F40'
                    ]
                }]
            },
            options: {
                responsive: true
            }
        });

    });

</script>

</asp:Content>