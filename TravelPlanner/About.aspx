<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="TravelPlanner.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>About Travel Planner</h1>
            <p>Learn more about this project and its purpose.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">

            <p class="text-muted" style="max-width:860px; font-size:14px;">
                Travel Planner is a web application that helps users discover popular Indian
                destinations, plan daily itineraries and manage their saved trips in one place.
                Users can search destinations like Goa, Manali, Jaipur, Udaipur, Mumbai and
                Ahmedabad, view ratings and reference budgets, choose travel dates and traveler
                counts, and generate fixed daily places with a cost estimate based on their group budget.
            </p>

            <br />

            <p class="text-muted" style="max-width:860px; font-size:14px;">
                The purpose of this website is to help travelers organize their time and estimate
                spending before a trip. Save a plan, review it in My Trips and track its planned
                dates. The website saves itineraries; it does not reserve hotels or tickets.
            </p>

            <br />

            <h2 class="section-title">Key Features</h2>

            <div class="row">

                <div class="col-3">
                    <div class="card">
                        <div class="card-body">
                            <div class="feature-icon"><i class="bi bi-search"></i></div>
                            <h3 style="font-size:16px; font-weight:600; margin-bottom:8px;">Search Destinations</h3>
                            <p class="text-muted" style="font-size:13px;">
                                Find destinations across India with simple search and category filters.
                            </p>
                        </div>
                    </div>
                </div>

                <div class="col-3">
                    <div class="card">
                        <div class="card-body">
                            <div class="feature-icon"><i class="bi bi-calendar-check"></i></div>
                            <h3 style="font-size:16px; font-weight:600; margin-bottom:8px;">Plan &amp; Save Trips</h3>
                            <p class="text-muted" style="font-size:13px;">
                                Choose dates, days, travelers and a budget, then save your daily itinerary.
                            </p>
                        </div>
                    </div>
                </div>

                <div class="col-3">
                    <div class="card">
                        <div class="card-body">
                            <div class="feature-icon"><i class="bi bi-heart-fill"></i></div>
                            <h3 style="font-size:16px; font-weight:600; margin-bottom:8px;">Manage Favorites</h3>
                            <p class="text-muted" style="font-size:13px;">
                                Save destinations you like and manage your saved itineraries in My Trips.
                            </p>
                        </div>
                    </div>
                </div>

            </div>

            <div class="note-box">
                This website is developed as a college semester project using ASP.NET Web Forms,
                C#, HTML, CSS and SQL Server.
            </div>

        </div>
    </section>

</asp:Content>
