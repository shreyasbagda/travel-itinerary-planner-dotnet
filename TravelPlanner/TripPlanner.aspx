<%@ Page Title="Trip Planner" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TripPlanner.aspx.cs" Inherits="TravelPlanner.TripPlanner" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="page-header"><div class="container">
        <h1>Plan Your Trip</h1><p>Build a day-by-day itinerary that fits your time and budget.</p>
    </div></section>
    <section class="section itinerary-page"><div class="container">
        <asp:Label ID="lblMessage" runat="server" CssClass="message message-error" role="alert" />
        <div class="two-col">
            <div class="col-main"><div class="card"><div class="card-body">
                <h2 class="itinerary-heading">Trip Details</h2>
                <div class="form-group">
                    <asp:Label runat="server" AssociatedControlID="ddlDestination" CssClass="form-label" Text="Destination" />
                    <asp:DropDownList ID="ddlDestination" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Settings_Changed" CssClass="form-control" />
                </div>
                <div class="itinerary-fields">
                    <div class="form-group">
                        <asp:Label runat="server" AssociatedControlID="txtTravelDate" CssClass="form-label" Text="Start date" />
                        <asp:TextBox ID="txtTravelDate" runat="server" AutoPostBack="true" OnTextChanged="Settings_Changed" CssClass="form-control" TextMode="Date" />
                    </div>
                    <div class="form-group">
                        <asp:Label runat="server" AssociatedControlID="ddlDays" CssClass="form-label" Text="Number of days" />
                        <asp:DropDownList ID="ddlDays" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Settings_Changed" CssClass="form-control">
                            <asp:ListItem>1</asp:ListItem><asp:ListItem>2</asp:ListItem><asp:ListItem Selected="True">3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem><asp:ListItem>5</asp:ListItem><asp:ListItem>6</asp:ListItem><asp:ListItem>7</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="itinerary-fields">
                    <div class="form-group">
                        <asp:Label runat="server" AssociatedControlID="ddlTravelers" CssClass="form-label" Text="Number of travelers" />
                        <asp:DropDownList ID="ddlTravelers" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Settings_Changed" CssClass="form-control">
                            <asp:ListItem>1</asp:ListItem><asp:ListItem Selected="True">2</asp:ListItem><asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem><asp:ListItem>5</asp:ListItem><asp:ListItem>6</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <asp:Label runat="server" AssociatedControlID="txtBudget" CssClass="form-label" Text="Your total budget (Rs.)" />
                        <asp:TextBox ID="txtBudget" runat="server" AutoPostBack="true" OnTextChanged="Settings_Changed" CssClass="form-control" MaxLength="12" placeholder="e.g. 15000" inputmode="decimal" />
                    </div>
                </div>
                <p class="itinerary-help">Budget is for the entire group and the whole trip. We select a Budget, Standard or Comfort estimate that fits it.</p>
                <asp:Button ID="btnGenerate" runat="server" Text="Generate itinerary" CssClass="btn btn-primary btn-block" OnClick="btnGenerate_Click" />
                <p class="itinerary-help">Places and daily estimates are fixed for your destination. After generating, changes to your trip details refresh the plan.</p>
            </div></div></div>
            <div class="col-side"><div class="summary">
                <h3>Trip Summary</h3>
                <asp:Panel ID="pnlSummary" runat="server" Visible="false">
                    <div class="summary-row"><span class="k">Destination</span><span class="v"><asp:Literal ID="litDestination" runat="server" Mode="Encode" /></span></div>
                    <div class="summary-row"><span class="k">Travel dates</span><span class="v"><asp:Literal ID="litDates" runat="server" Mode="Encode" /></span></div>
                    <div class="summary-row"><span class="k">Travelers</span><span class="v"><asp:Literal ID="litTravelers" runat="server" /></span></div>
                    <div class="summary-row"><span class="k">Travel style</span><span class="v"><asp:Literal ID="litLevel" runat="server" Mode="Encode" /></span></div>
                    <div class="summary-row"><span class="k">Your budget</span><span class="v"><asp:Literal ID="litBudget" runat="server" /></span></div>
                    <hr class="divider" />
                    <div class="summary-row total"><span class="k">Estimated total</span><span class="v"><asp:Literal ID="litTotal" runat="server" /></span></div>
                    <asp:Label ID="lblBudgetStatus" runat="server" CssClass="budget-status" />
                </asp:Panel>
                <asp:Panel ID="pnlStart" runat="server"><p class="text-muted">Enter your trip details and generate an itinerary to begin.</p></asp:Panel>
                <p class="itinerary-help">Estimate = sum of fixed daily costs per person &times; travelers. Includes stay for nights only, food, local travel and sightseeing allowances. Travel to the destination is excluded. These are planning estimates, not live booking quotes.</p>
            </div></div>
        </div>
        <asp:Panel ID="pnlItinerary" runat="server" Visible="false" CssClass="itinerary-list">
            <h2>Your day-by-day itinerary</h2>
            <p class="text-muted">Follow the fixed places below. Daily costs and the estimated total are calculated automatically from your budget level. Check opening hours before visiting.</p>
            <asp:Repeater ID="rptDays" runat="server"><ItemTemplate>
                <div class="card itinerary-day"><div class="card-body">
                    <h3 class="itinerary-heading"><span class="day-number">Day <%#: Eval("DayNumber") %></span></h3>
                    <div class="itinerary-activities">
                        <div><h4>Morning</h4><p><%#: Eval("Morning") %></p></div>
                        <div><h4>Afternoon</h4><p><%#: Eval("Afternoon") %></p></div>
                        <div><h4>Evening</h4><p><%#: Eval("Evening") %></p></div>
                    </div>
                    <p class="fixed-day-cost">Estimated cost per person for this day: Rs. <%#: Eval("EstimatedCost", "{0:N2}") %></p>
                    <p class="itinerary-help">Stay: Rs. <%#: Eval("StayCost", "{0:N2}") %> &middot;
                        Food: Rs. <%#: Eval("FoodCost", "{0:N2}") %> &middot;
                        Local travel: Rs. <%#: Eval("TransportCost", "{0:N2}") %> &middot;
                        Sightseeing: Rs. <%#: Eval("SightseeingCost", "{0:N2}") %></p>
                </div></div>
            </ItemTemplate></asp:Repeater>
            <div class="itinerary-actions">
                <asp:Button ID="btnSave" runat="server" Text="Save itinerary" CssClass="btn btn-primary" OnClick="btnSave_Click" />
            </div>
            <p class="itinerary-help">Save this itinerary to My Trips. The last day has no overnight stay charge. Tickets and hotels are not booked by this planner.</p>
        </asp:Panel>
    </div></section>
</asp:Content>
