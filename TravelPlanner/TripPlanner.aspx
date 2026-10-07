<%@ Page Title="Trip Planner" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TripPlanner.aspx.cs" Inherits="TravelPlanner.TripPlanner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>Plan Your Trip</h1>
            <p>Fill in the details below to book your trip.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="two-col">

                <!-- ===== Left: booking form ===== -->
                <div class="col-main">
                    <div class="card">
                        <div class="card-body">

                            <h2 style="font-size:18px; font-weight:600; margin-bottom:18px;">Trip Details</h2>

                            <div class="form-group">
                                <label class="form-label">Destination</label>
                                <%-- the list is filled from the Destinations table --%>
                                <asp:DropDownList ID="ddlDestination" runat="server" CssClass="form-control"
                                                  AutoPostBack="true"
                                                  OnSelectedIndexChanged="Trip_Changed"></asp:DropDownList>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Travel Date</label>
                                <asp:TextBox ID="txtTravelDate" runat="server" CssClass="form-control"
                                             TextMode="Date"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Number of Travelers</label>
                                <asp:DropDownList ID="ddlTravelers" runat="server" CssClass="form-control"
                                                  AutoPostBack="true"
                                                  OnSelectedIndexChanged="Trip_Changed">
                                    <asp:ListItem Text="1" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="2" Value="2" Selected="True"></asp:ListItem>
                                    <asp:ListItem Text="3" Value="3"></asp:ListItem>
                                    <asp:ListItem Text="4" Value="4"></asp:ListItem>
                                    <asp:ListItem Text="5" Value="5"></asp:ListItem>
                                    <asp:ListItem Text="6" Value="6"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <asp:Button ID="btnConfirmTrip" runat="server" CssClass="btn btn-primary btn-block"
                                        Text="Confirm Trip" OnClick="btnConfirmTrip_Click" />

                            <asp:Label ID="lblMessage" runat="server" CssClass="message message-error"></asp:Label>

                        </div>
                    </div>
                </div>

                <!-- ===== Right: budget summary, recalculated on every change ===== -->
                <div class="col-side">
                    <div class="summary">

                        <h3>Trip Summary</h3>

                        <div class="summary-row">
                            <span class="k">Destination</span>
                            <span class="v"><asp:Literal ID="litDestination" runat="server"></asp:Literal></span>
                        </div>

                        <div class="summary-row">
                            <span class="k">Budget per person</span>
                            <span class="v"><asp:Literal ID="litPerPerson" runat="server"></asp:Literal></span>
                        </div>

                        <div class="summary-row">
                            <span class="k">Travelers</span>
                            <span class="v"><asp:Literal ID="litTravelers" runat="server"></asp:Literal></span>
                        </div>

                        <hr class="divider" />

                        <div class="summary-row total">
                            <span class="k">Estimated Total</span>
                            <span class="v"><asp:Literal ID="litTotal" runat="server"></asp:Literal></span>
                        </div>

                        <p class="text-muted" style="font-size:12px; margin-top:12px;">
                            Total = budget per person &times; number of travelers</p>

                    </div>
                </div>

            </div>
        </div>
    </section>

</asp:Content>
