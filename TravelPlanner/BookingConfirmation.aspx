<%@ Page Title="Booking Confirmation" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BookingConfirmation.aspx.cs" Inherits="TravelPlanner.BookingConfirmation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="form-page">
        <div class="container">
            <div class="form-card" style="width:560px;">

                <div class="success-icon"><i class="bi bi-check-lg"></i></div>

                <h1>Booking Confirmed!</h1>
                <p class="subtitle">
                    Your trip has been booked successfully.
                    A confirmation has been sent to your email.
                </p>

                <div class="summary">
                    <div class="summary-row">
                        <span class="k">Booking ID</span>
                        <span class="v"><asp:Label ID="lblBookingId" runat="server"></asp:Label></span>
                    </div>
                    <div class="summary-row">
                        <span class="k">Destination</span>
                        <span class="v"><asp:Label ID="lblDestination" runat="server"></asp:Label></span>
                    </div>
                    <div class="summary-row">
                        <span class="k">Travel Date</span>
                        <span class="v"><asp:Label ID="lblTravelDate" runat="server"></asp:Label></span>
                    </div>
                    <div class="summary-row">
                        <span class="k">Travelers</span>
                        <span class="v"><asp:Label ID="lblTravelers" runat="server"></asp:Label></span>
                    </div>

                    <hr class="divider" />

                    <div class="summary-row total">
                        <span class="k">Total Amount</span>
                        <span class="v"><asp:Label ID="lblTotal" runat="server"></asp:Label></span>
                    </div>
                </div>

                <div style="text-align:center; margin-top:20px;">
                    <asp:Button ID="btnMyTrips" runat="server" CssClass="btn btn-primary"
                                Text="View My Trips" OnClick="btnMyTrips_Click" />
                    <a href="Default.aspx" class="btn btn-outline">Back to Home</a>
                </div>

            </div>
        </div>
    </section>

</asp:Content>
