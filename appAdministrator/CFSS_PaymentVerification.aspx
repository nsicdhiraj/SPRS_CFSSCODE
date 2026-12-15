<%@ Page Title="" Language="C#" MasterPageFile="~/appMaster/Admin.master" AutoEventWireup="true" CodeFile="CFSS_PaymentVerification.aspx.cs" Inherits="appAdministrator_CFSS_PaymentVerification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <style>
        /* ==============================
   GENERAL PAGE STYLING
================================= */

        body {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 13px;
            margin: 15px;
            color: #222;
        }

        /* PAGE HEADING */
        .page-heading {
            background: #28568f;
            color: white;
            padding: 11px 15px;
            font-size: 17px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        /* TOP SECTION */
        .page-top {
            min-height: 35px;
            margin-bottom: 10px;
        }

        /* BACK BUTTON */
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

        /* ==============================
   PAYMENT CONTAINER
================================= */

        .payment-container {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: stretch;
            width: 100%;
            box-sizing: border-box;
        }

        /* PAYMENT PANELS */
        .payment-panel {
            width: calc(50% - 7.5px);
            flex: 0 0 calc(50% - 7.5px);
            min-width: 0;
            border: 1px solid #ccc;
            padding: 12px;
            background: #fff;
            box-sizing: border-box;
        }

            /* NSIC FULL WIDTH WHEN INSPECTION IS HIDDEN */
            .payment-panel.full-width {
                width: 100%;
                flex: 0 0 100%;
            }

        /* SECTION HEADING */
        .section-heading {
            color: #28568f;
            font-size: 17px;
            font-weight: bold;
            border-bottom: 2px solid #28568f;
            padding-bottom: 8px;
            margin-bottom: 15px;
        }

        /* ==============================
   PAYMENT FEE TABLE
================================= */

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

        /* SUB HEADING */
        .sub-heading {
            background: #dedede;
            padding: 7px;
            font-weight: bold;
            margin: 12px 0;
        }

        /* ==============================
   PAYMENT GRID
================================= */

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

        /* ==============================
   VERIFICATION CONFIRMATION
================================= */

        .verification-container {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            width: 100%;
            padding: 16px;
            margin-top: 15px;
            background: #fff8e6;
            border: 1px solid #e5c76b;
            border-radius: 5px;
            box-sizing: border-box;
        }

            .verification-container input[type="checkbox"] {
                width: 18px;
                height: 18px;
                margin: 2px 0 0 0;
                cursor: pointer;
                flex-shrink: 0;
            }

        .verification-message {
            display: block;
            font-size: 13px;
            line-height: 1.7;
            color: #333;
            font-weight: 600;
            cursor: pointer;
        }

        /* ==============================
   SUBMIT BUTTON CONTAINER
================================= */

        .submit-container {
            display: block;
            flex: 0 0 100%;
            width: 100%;
            clear: both;
            text-align: center;
            margin-top: 15px;
            margin-bottom: 20px;
            padding: 15px 0;
            box-sizing: border-box;
        }

        /* ==============================
   SUBMIT BUTTON
================================= */

        .btn-submit {
            background: #198754;
            color: #fff;
            padding: 11px 45px;
            border: none;
            border-radius: 5px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease;
        }

            .btn-submit:hover:not(:disabled) {
                background: #146c43;
            }

            /* DISABLED SUBMIT BUTTON */
            .btn-submit:disabled {
                background: #999 !important;
                color: #fff !important;
                cursor: not-allowed !important;
                opacity: 0.7;
            }

        /* ==============================
   TABLET AND MOBILE RESPONSIVE
================================= */

        @media (max-width: 768px) {

            .payment-container {
                flex-direction: column;
                gap: 15px;
            }

            .payment-panel,
            .payment-panel.full-width {
                width: 100%;
                flex: 0 0 100%;
            }

            .fee-label {
                width: 50%;
            }

            .fee-value {
                white-space: normal;
            }

            .verification-container {
                padding: 12px;
            }

            .verification-message {
                font-size: 12px;
            }

            .submit-container {
                width: 100%;
            }

            .btn-submit {
                width: 100%;
                max-width: 250px;
            }
        }
    </style>

    <script type="text/javascript">

function toggleSubmitButton() {

    var chk = document.getElementById('<%= chkVerifyDetails.ClientID %>');
        var btn = document.getElementById('<%= btnSubmit.ClientID %>');

        if (chk && btn) {
            btn.disabled = !chk.checked;
        }
    }

    function confirmSubmit() {

    var chk = document.getElementById('<%= chkVerifyDetails.ClientID %>');

    if (!chk || !chk.checked) {
        alert('Please verify the payment details before submitting.');
        return false;
    }

    return confirm(
        'Are you sure you have verified all payment details?\n\n' +
        'Once confirmed, the payment details will be posted to the CFSS application.'
    );
}

document.addEventListener("DOMContentLoaded", function () {
    toggleSubmitButton();
});

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="page-top">
        <asp:Button ID="btnBack" runat="server" OnClick="btnBack_Click"
            Text="Back"
            CssClass="back-button"
            CausesValidation="false" />
    </div>

    <div class="page-heading">
        CFSS – Payment Verification Details
    </div>

    <div class="payment-container">

        <!-- NSIC PAYMENT DETAILS -->
        <div id="divNSIC" runat="server" class="payment-panel">

            <div class="section-heading">
                NSIC Payment Details
            </div>

            <table class="fee-table">
                <tr>
                    <td class="fee-label">Paid Amount:</td>
                    <td class="fee-value">Rs.
                        <asp:Label ID="lblNSICPaidAmount" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Paid GST:</td>
                    <td class="fee-value">Rs.
                        <asp:Label ID="lblNSICPaidGST" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Payment Mode:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblNSICFeePaymentMode" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Transaction No.:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblNSICTransactionNo" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Bank Name.:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblNSICFeeBankname" runat="server" />
                        </b>
                    </td>
                </tr>

                <tr>
                    <td class="fee-label">Branch Name.:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblNSICFeeBranch" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Transaction Date:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblNSICFeeTrDate" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Remarks:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblNsicFeeRemarks" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Ledger Id:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblLedgerId" runat="server" />
                        </b>
                    </td>
                </tr>

                <tr>
                    <td class="fee-label">Ledger Name:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblLedgerName" runat="server" />
                        </b>
                    </td>
                </tr>

            </table>



        </div>


        <!-- INSPECTION AGENCY PAYMENT DETAILS -->
        <asp:Panel ID="pnlInspectionAgency" runat="server"
            CssClass="payment-panel" Visible="false">

            <div class="section-heading">
                Inspection Agency Payment Details
            </div>

            <table class="fee-table">
                <tr>
                    <td class="fee-label">Inspection Fees:</td>
                    <td class="fee-value">Rs.
                        <asp:Label ID="lblInspectionFee" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Service Tax:</td>
                    <td class="fee-value">Rs.
                        <asp:Label ID="lblInspectionTax" runat="server"></asp:Label>
                    </td>
                </tr>
                 
                <tr>
                    <td class="fee-label">Payment Mode:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblInspectionPaymentMode" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Transaction No.:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblInspectionTranNumber" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Bank Name.:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblInspectionBankName" runat="server" />
                        </b>
                    </td>
                </tr>

                <tr>
                    <td class="fee-label">Branch Name.:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblInspectionBranchname" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Transaction Date:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblInspectionTranDate" runat="server" />
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="fee-label">Remarks:</td>
                    <td class="fee-value">
                        <b>
                            <asp:Label ID="lblInspectionRemarks" runat="server" />
                        </b>
                    </td>
                </tr>


            </table>




        </asp:Panel>


        <!-- VERIFICATION CONFIRMATION -->
        <div class="verification-container">

            <asp:CheckBox ID="chkVerifyDetails" runat="server"
                Text=""
                onclick="toggleSubmitButton();" />

            <label for="<%= chkVerifyDetails.ClientID %>"
                class="verification-message">
                “I have reviewed the payment details displayed above and confirm that they are correct to the best of my knowledge".

            </label>

        </div>

        <!-- COMMON SUBMIT BUTTON -->
        <div class="submit-container">

            <asp:Button ID="btnSubmit" runat="server"
                Text="Submit"
                CssClass="btn-submit"
                OnClick="btnSubmit_Click"
                CausesValidation="false"
                OnClientClick="return confirmSubmit();" />

            <asp:Label ID="lblMsg" runat="server" Font-Bold="true" ForeColor="red"></asp:Label>

        </div>

    </div>
</asp:Content>

