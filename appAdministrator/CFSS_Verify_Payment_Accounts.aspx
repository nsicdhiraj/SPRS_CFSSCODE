<%@ Page Title="" Language="C#" MasterPageFile="~/appMaster/Admin.master" AutoEventWireup="true" CodeFile="CFSS_Verify_Payment_Accounts.aspx.cs" Inherits="appAdministrator_Verify_Payment_Accounts_CFSS" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
  <style>
      .page-heading {
    background: #28568f;
    color: white;
    padding: 11px 15px;
    font-size: 17px;
    font-weight: bold;
    margin-bottom: 15px;
}

.payment-container {
    display: flex;
    gap: 20px;
    align-items: flex-start;
    flex-wrap: wrap;
}

.payment-panel {
    flex: 1 1 450px;
    min-width: 0;
    border: 1px solid #ccc;
    padding: 12px;
    background: #fff;
    box-sizing: border-box;
}

.section-heading {
    color: #28568f;
    font-size: 17px;
    font-weight: bold;
    border-bottom: 2px solid #28568f;
    padding-bottom: 8px;
    margin-bottom: 15px;
}

.fee-table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 18px;
}

    .fee-table td {
        padding: 10px 5px;
        font-size: 13px;
    }

.fee-label {
    font-weight: bold;
    width: 60%;
}

.fee-value {
    text-align: right;
    white-space: nowrap;
}

.sub-heading {
    background: #dedede;
    padding: 7px;
    font-weight: bold;
    margin: 12px 0;
}

.payment-grid {
    width: 100%;
    border-collapse: collapse;
}

    .payment-grid th {
        background: #28568f;
        color: white;
        padding: 8px;
        text-align: left;
    }

    .payment-grid td {
        border: 1px solid #ccc;
        padding: 8px;
    }

.back-button {
    background: #28568f;
    color: white;
    padding: 7px 20px;
    text-decoration: none;
    border: none;
    cursor: pointer;
    font-weight: bold;
    float: right;
}

    .back-button:hover {
        background: #173e70;
        color: white;
    }

.page-top {
    min-height: 35px;
    margin-bottom: 10px;
}

@media(max-width: 768px) {
    .payment-container {
        flex-direction: column;
    }

    .payment-panel {
        width: 100%;
        flex-basis: auto;
    }
}



/* Responsive Table Container */
.table-responsive-custom {
    width: 100%;
    overflow-x: auto;
    overflow-y: hidden;
    border: 1px solid #24558b;
    margin-top: 10px;
    -webkit-overflow-scrolling: touch;
}

/* Main Grid */
.custom-grid {
    width: 100%;
    min-width: 750px;
    border-collapse: collapse;
    border: 1px solid #24558b;
    font-family: Arial, Helvetica, sans-serif;
    font-size: 12px;
    color: #000;
    margin-bottom: 0;
}

    /* Header */
    .custom-grid th {
        background-color: #28568f;
        color: #fff;
        font-weight: bold;
        text-align: left;
        padding: 7px 5px;
        border: 1px solid #fff;
        height: 52px;
        vertical-align: middle;
        white-space: normal;
    }

    /* Data Rows */
    .custom-grid td {
        background-color: #dceff5;
        color: #000;
        padding: 5px;
        border: 1px solid #28568f;
        vertical-align: middle;
        height: 35px;
    }

    /* Alternating Rows */
    .custom-grid tr:nth-child(even) td {
        background-color: #eaf5f9;
    }

    /* Hover Effect */
    .custom-grid tr:hover td {
        background-color: #c8e3ef;
    }

/* Set / View Form Links */
.grid-action-link,
.grid-view-link {
    color: #000;
    text-decoration: none;
    cursor: pointer;
    display: inline-block;
    text-align: center;
}

/* Payment Details Button */
.grid-view-button {
    display: block;
    background-color: #28568f;
    color: #fff !important;
    text-decoration: none !important;
    text-align: center;
    font-weight: bold;
    padding: 3px 10px;
    border: 1px solid #9ab6d0;
    cursor: pointer;
    width: 100%;
    box-sizing: border-box;
}

    .grid-view-button:hover {
        background-color: #173e70;
        color: #fff !important;
    }

/* Mobile Responsive */
@media screen and (max-width: 768px) {

    .table-responsive-custom {
        width: 100%;
        overflow-x: auto;
    }

    .custom-grid {
        min-width: 750px;
        font-size: 11px;
    }

        .custom-grid th {
            padding: 6px 4px;
        }

        .custom-grid td {
            padding: 5px 4px;
        }
}


.grid-main-heading {
    background-color: #28568f;
    color: #ffffff;
    font-size: 16px;
    font-weight: 600;
    padding: 10px 12px;
    margin: 15px 0 0 0;
    border: 1px solid #28568f;
    font-family: Arial, Helvetica, sans-serif;
}

.table-responsive-custom {
    width: 100%;
    overflow-x: auto;
    margin-bottom: 15px;
}
 </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     <asp:UpdatePanel ID="UpdatePanel3" runat="server">
     <ContentTemplate>

    <h4 class="grid-main-heading">Verify SPRS Fee & Payment Details Before Posting to CFSS (Pending Application Form)
</h4>
    <div class="table-responsive-custom">

        <asp:GridView ID="gvPaymentDetails" runat="server" OnRowCommand="gvPaymentDetails_RowCommand"
            AutoGenerateColumns="False"
            CssClass="custom-grid"
            GridLines="Both"
            Width="100%"
            EmptyDataText="No payment records found."
            ShowHeaderWhenEmpty="True">

            <Columns>
                <asp:TemplateField HeaderText="S.No." HeaderStyle-Width="6%">
                    <ItemTemplate>
                        <%#Container.DataItemIndex+1 %>
                    </ItemTemplate>
                </asp:TemplateField>


                <asp:BoundField DataField="CompanyName" HeaderText="Company Name" />

                <asp:BoundField DataField="CompStatus" HeaderText="Application Type" />

                <asp:BoundField DataField="LastYearTurnover" HeaderText="Last Year Turnover" />

                <asp:BoundField DataField="TotalFee" HeaderText="Total Fee" />

                <asp:BoundField DataField="TotalServiceTax" HeaderText="Total GST" />

                <asp:BoundField DataField="TotalPaid" HeaderText="Amount Paid" />

                <asp:BoundField DataField="TotalTaxPaid" HeaderText="GST Paid" />

                <asp:BoundField DataField="PendingAmount" HeaderText="Pending Amount" />

               

                <asp:BoundField DataField="ExcessAmount" HeaderText="Excess Amount" />

               

                <asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />

               
                <asp:TemplateField HeaderText="Verify Payment Details">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkPaymentDetails" runat="server"
                            Text="Verify"
                            CssClass="grid-view-button"
                            CommandName="ViewPayment"
                            CommandArgument='<%# Eval("CompanyId") + "|" + Eval("FormType") %>'>
        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

<h4 class="grid-main-heading">Verify SPRS Fee & Payment Details Before Posting to CFSS (Filled Application Form)
</h4>
    <div class="table-responsive-custom">

        <asp:GridView ID="gv_Filled" runat="server" OnRowCommand="gv_Filled_RowCommand"
            AutoGenerateColumns="False"
            CssClass="custom-grid"
            GridLines="Both"
            Width="100%"
            EmptyDataText="No payment records found."
            ShowHeaderWhenEmpty="True">

            <Columns>
                <asp:TemplateField HeaderText="S.No." HeaderStyle-Width="6%">
                    <ItemTemplate>
                        <%#Container.DataItemIndex+1 %>
                    </ItemTemplate>
                </asp:TemplateField>

                       <%-- <asp:BoundField DataField="CompanyName" HeaderText="Company Name" />

        <asp:BoundField DataField="CompStatus" HeaderText="Application Type" />

        <asp:BoundField DataField="LastYearTurnover" HeaderText="Last Year Turnover" />

        <asp:BoundField DataField="TotalFee" HeaderText="Total Fee" />

        <asp:BoundField DataField="TotalServiceTax" HeaderText="Total GST" />

        <asp:BoundField DataField="TotalPaid" HeaderText="Amount Paid" />

        <asp:BoundField DataField="TotalTaxPaid" HeaderText="GST Paid" />

        <asp:BoundField DataField="PendingAmount" HeaderText="Pending Amount" />

       

        <asp:BoundField DataField="ExcessAmount" HeaderText="Excess Amount" />

       

        <asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />

       
        <asp:TemplateField HeaderText="Verify Payment Details">
            <ItemTemplate>
                <asp:LinkButton ID="lnkPaymentDetails" runat="server"
                    Text="Verify"
                    CssClass="grid-view-button"
                    CommandName="ViewPayment"
                    CommandArgument='<%# Eval("CompanyId") + "|" + Eval("FormType") %>'>
</asp:LinkButton>
            </ItemTemplate>
        </asp:TemplateField>--%>
                <asp:BoundField DataField="fGPtbl_Company_Name" HeaderText="Company Name" />

                <asp:BoundField DataField="AppType" HeaderText="Application Type" />

                <asp:BoundField DataField="LastTurnover" HeaderText="Last Year Turnover" />

                <asp:BoundField DataField="TotalFee" HeaderText="Total Fee" />

                <asp:BoundField DataField="TotalServiceTax" HeaderText="Total GST" />

                <asp:BoundField DataField="AmountPaid" HeaderText="Amount Paid" />

                <asp:BoundField DataField="ServiceTaxPaid" HeaderText="GST Paid" />

                <asp:BoundField DataField="BalanceAmount" HeaderText="Pending Amount" />

               

                <asp:BoundField DataField="ExcessAmount" HeaderText="Excess Amount" />

                

                <asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />

                
                <asp:TemplateField HeaderText="Verify Payment Details">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkPaymentDetailss" runat="server"
                            Text="Verify"
                            CssClass="grid-view-button"
                            CommandName="ViewPayment"
                            CommandArgument='<%# Eval("fGPtbl_CUnit_CompanyId") + "|" + Eval("Formtype") %>'>
        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField> 

            </Columns>

        </asp:GridView>

    </div>


   </ContentTemplate>

<%--<Triggers>
    <asp:PostBackTrigger ControlID="Button1" />
    <asp:PostBackTrigger ControlID="imgbtnCalendar" />
</Triggers>--%>
 </asp:UpdatePanel>

</asp:Content>

