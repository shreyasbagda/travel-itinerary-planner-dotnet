<%@ Page Title="Saved Itinerary" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BookingConfirmation.aspx.cs" Inherits="TravelPlanner.BookingConfirmation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="page-header"><div class="container"><h1>Your Saved Trip</h1><p>Your itinerary is stored in My Trips and is ready to review.</p></div></section>
    <section class="section itinerary-page"><div class="container">
        <div class="two-col">
            <div class="col-main">
                <asp:Image ID="imgDestination" runat="server" CssClass="itinerary-photo" />
                <h2 class="itinerary-heading"><asp:Literal ID="litDestination" runat="server" Mode="Encode" /></h2>
                <p><asp:Literal ID="litDates" runat="server" Mode="Encode" /></p>
                <p class="itinerary-help">This is a saved travel plan. It does not reserve hotels or tickets.</p>
            </div>
            <div class="col-side"><div class="summary">
                <h3>Trip Summary</h3>
                <div class="summary-row"><span class="k">Travelers</span><span class="v"><asp:Literal ID="litTravelers" runat="server" /></span></div>
                <div class="summary-row"><span class="k">Status</span><asp:Label ID="lblStatus" runat="server" /></div>
                <div class="summary-row"><span class="k">Your budget</span><span class="v"><asp:Literal ID="litBudget" runat="server" /></span></div>
                <hr class="divider" />
                <div class="summary-row total"><span class="k">Estimated total</span><span class="v"><asp:Literal ID="litTotal" runat="server" /></span></div>
                <asp:Label ID="lblBudgetStatus" runat="server" CssClass="budget-status" />
            </div></div>
        </div>
        <div class="note-box">Status follows the planned dates: Upcoming before the start, Ongoing through the last day, and Completed from the following day. Cancelled trips stay cancelled.</div>
        <asp:Panel ID="pnlLegacy" runat="server" Visible="false" CssClass="note-box">This older trip has no saved itinerary or personal budget. Its original estimate is shown, and its travel date is treated as a one-day trip for status.</asp:Panel>
        <asp:Repeater ID="rptDays" runat="server"><ItemTemplate>
            <div class="card itinerary-day"><div class="card-body">
                <h3 class="itinerary-heading">Day <%#: Eval("DayNumber") %></h3>
                <div class="itinerary-activities">
                    <div><h4>Morning</h4><p><%#: Eval("Morning") %></p></div>
                    <div><h4>Afternoon</h4><p><%#: Eval("Afternoon") %></p></div>
                    <div><h4>Evening</h4><p><%#: Eval("Evening") %></p></div>
                </div>
                <p class="itinerary-help">Estimated cost per person: Rs. <%#: Eval("EstimatedCost", "{0:N2}") %></p>
            </div></div>
        </ItemTemplate></asp:Repeater>
        <div class="itinerary-actions"><a href="MyTrips.aspx" class="btn btn-primary">View My Trips</a><a href="TripPlanner.aspx" class="btn btn-outline">Plan another trip</a></div>
    </div></section>
</asp:Content>
