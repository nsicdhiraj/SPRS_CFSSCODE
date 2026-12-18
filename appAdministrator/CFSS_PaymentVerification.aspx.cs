
using NSICGP_VBClassLibrary;

using System;

using System.Collections;
using System.Collections.Generic;
using System.ComponentModel.Design;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.Security;
using System.Web.UI;

using System.Web.UI.WebControls;


public partial class appAdministrator_CFSS_PaymentVerification : System.Web.UI.Page
{
    SqlCommand MySqlComm;
    SqlDataAdapter MyAdp;
    SqlDataReader MyDr;
    System.Data.DataSet MyDs;
    DataTable MyDt;
    FormInputReplace objInputReplace;
    int ErrorId = 0;
    int UserId, RoleId, DepartmentId;
    int CompanyId = 0;
    int FormType = 0;
    int PID = 0;
    string AppType, UserFullName;
    string strUAM;
    string strPAN;
    public void FunRequest()
    {
        DecryptEncrypt objDecEnc = new DecryptEncrypt();
        string UserEmailID = string.Empty;
        try
        {
            UserId = Convert.ToInt32(objDecEnc.Decrypt(Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["USERID"]).Replace(" ", "+")).ToString());
            RoleId = Convert.ToInt32(objDecEnc.Decrypt(Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["ROLEID"]).Replace(" ", "+")).ToString());// Convert.ToInt32(Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["ROLEID"]).ToString());
            DepartmentId = Convert.ToInt32(objDecEnc.Decrypt(Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["DEPARTMENTID"]).Replace(" ", "+")).ToString());// Convert.ToInt32(Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["DEPARTMENTID"]).ToString());
            UserFullName = Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["USERFULLNAME"]).ToString();//objDecEnc.Decrypt(Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["USERFULLNAME"]).Replace(" ", "+")).ToString();
            UserEmailID = Server.HtmlEncode(Request.Cookies["OSUYULUKR8"]["UserEmailId"]).ToString();

        }
        catch
        {
            UserId = 0;
            RoleId = 0;
            DepartmentId = 0;
            UserFullName = "";
            //UserEmailID = "";
        }
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        FunRequest();

        int.TryParse(Request.QueryString["CompanyId"], out CompanyId);
        int.TryParse(Request.QueryString["FormType"], out FormType);
        AppType = Request.QueryString["App"] ?? string.Empty;
        int.TryParse(Request.QueryString["PID"], out PID);

        if (!Page.IsPostBack)
        {
            if (AppType == "PendingApp")
            {
                BindPaymentDetails(CompanyId, FormType, PID);
            }
            if (AppType == "FilledApp")
            {
                BindPaymentDetails_FilledApp(CompanyId, FormType, UserId);
            }
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (!chkVerifyDetails.Checked)
        {
            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "VerifyAlert",
                "alert('Please verify the payment details before submitting.');",
                true
            );

            return;
        }

        #region  If Unit Is not Registered with CFSS then call API to push data to CFSS Portal
        int CFSSUNITID = 0;
        DataSet dsComp = new DataSet();
        CFSSService obj = new CFSSService();
        dsComp = obj.FetchCompanyUAM_PAN_CFSS(CompanyId);
        strUAM = dsComp.Tables[0].Rows[0]["fGtbl_Company_AdharNumber"].ToString();
        strPAN = dsComp.Tables[0].Rows[0]["fGPtbl_Company_PAN"].ToString();
        CFSSUNITID = obj.CallApi_CFSSUNITID_Company(strUAM, "", strPAN);
        if (CFSSUNITID != 0)
        {
            bool isUpdated = obj.UpdateCFSSUnitID_IfNull(CompanyId, CFSSUNITID);
        }

        else
        {
            string json = CFSSService.GetUnitDetailJson_R_RA(CompanyId);

            string errorMessage;
            bool isSuccess = obj.PostUnitDetailsToCFSS(CompanyId, json, out errorMessage);

            if (!isSuccess)
            {
                lblMsg.Text = errorMessage;
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
        }
        #endregion



        if (FormType == 1)
        {
            #region CFSS Code Payment Response API Call to fetch Payment response from CFSS and update in DB


            string apiUrl = ConfigurationManager.AppSettings["CFSS_PaymentPostingAPIUrl"];
            CFSSService service = new CFSSService();
            string apiMessage = "";

            string result = service.ProcessPayment_Updated(CompanyId, FormType, apiUrl, "Fresh", "Advance", out apiMessage);
            if (result == "SUCCESS")
            {
                Response.Redirect("CFSS_Verify_Payment_Accounts.aspx?StatusR=1");
            }
            else
            {
                lblMsg.Text = Server.HtmlEncode(string.IsNullOrEmpty(apiMessage) ? "Payment response failed from CFSS Server. Please try again or contact support." : apiMessage);
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
            #endregion
        }

        if (FormType == 2)
        {
            #region CFSS Code Payment Response API Call to fetch Payment response from CFSS and update in DB 

            string apiUrlR = ConfigurationManager.AppSettings["CFSS_PaymentPostingAPIUrl"];
            CFSSService serviceR = new CFSSService();
            string apiMessage = "";
            string resultR = serviceR.ProcessPayment_Updated(CompanyId, FormType, apiUrlR, "Renewal", "Advance", out apiMessage);
            if (resultR == "SUCCESS")
            {
                Response.Redirect("CFSS_Verify_Payment_Accounts.aspx?StatusR=1");
            }
            else
            {

                lblMsg.Text = Server.HtmlEncode(string.IsNullOrEmpty(apiMessage) ? "Payment response failed from CFSS Server. Please try again or contact support." : apiMessage);
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
            #endregion
        }
        else if (FormType == 3)
        {
            #region CFSS Code Payment Response API Call to fetch Payment response from CFSS and update in DB 
            string apiUrlRA = ConfigurationManager.AppSettings["CFSS_PaymentPostingAPIUrl"];
            CFSSService serviceRA = new CFSSService();
            string apiMessage = "";
            string resultRA = serviceRA.ProcessPayment_Updated(CompanyId, FormType, apiUrlRA, "RA", "Advance", out apiMessage);
            if (resultRA == "SUCCESS")
            {
                Response.Redirect("CFSS_Verify_Payment_Accounts.aspx?StatusR=1");
            }
            else
            {

                lblMsg.Text = Server.HtmlEncode(string.IsNullOrEmpty(apiMessage) ? "Payment response failed from CFSS Server. Please try again or contact support." : apiMessage);
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
            #endregion
        }
    }
    public DataTable Company_Fetch_Record()
    {
        MyDt = new DataTable();
        try
        {

            MyAdp = new SqlDataAdapter("CFSS_GPsp_Company_Update_CFSSUNITID", DBManager.ConnectToDB());
            // MyAdp = new SqlDataAdapter("GPsp_Company_Certificate_fetch_Search_Online_New_CFSS", DBManager.ConnectToDB());
            MyAdp.SelectCommand.CommandType = CommandType.StoredProcedure;
            MyAdp.SelectCommand.CommandTimeout = 60000;

            MyAdp.Fill(MyDt);
        }
        catch (Exception ex)
        {
            ErrHandler.WriteError(ex.Message);
        }
        finally
        {
            MyAdp.Dispose();
            DBManager.CloseConnection();
        }
        return MyDt;
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("CFSS_Verify_Payment_Accounts.aspx");
    }

    private void BindPaymentDetails(int companyId, int formType, int PID)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["DBConnectionString"].ConnectionString))
        {
            using (SqlCommand cmd = new SqlCommand("CFSS_Check_UnitPaymentStatus_Accounts_Verification", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@CompanyId", companyId);
                cmd.Parameters.AddWithValue("@FormType", formType);
                cmd.Parameters.AddWithValue("@PID", PID);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();

                da.Fill(ds);

                if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    lblNSICPaidAmount.Text = ds.Tables[0].Rows[0]["TotalPaid"] != DBNull.Value ? Convert.ToDecimal(ds.Tables[0].Rows[0]["TotalPaid"]).ToString("N2") : "0.00";
                    lblNSICPaidGST.Text = ds.Tables[0].Rows[0]["TotalTaxPaid"] != DBNull.Value ? Convert.ToDecimal(ds.Tables[0].Rows[0]["TotalTaxPaid"]).ToString("N2") : "0.00";
                    lblNSICTransactionNo.Text = ds.Tables[0].Rows[0]["TRANSACTIONNO"].ToString();
                    lblNSICFeePaymentMode.Text = ds.Tables[0].Rows[0]["PaymentMode"].ToString();
                    lblNSICFeeBankname.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_BankName"].ToString(); ;
                    lblNSICFeeBranch.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_BankBranch"].ToString(); ;
                    lblNSICFeeTrDate.Text = ds.Tables[0].Rows[0]["TransactionDate"].ToString(); ;
                    lblNsicFeeRemarks.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_PaymentRemarks"].ToString(); ;
                    lblLedgerId.Text = ds.Tables[0].Rows[0]["Bank_LedgerId"].ToString(); ;
                    lblLedgerName.Text = ds.Tables[0].Rows[0]["Bank_Ledgername"].ToString(); ;

                }

            }
        }
    }

    private void BindPaymentDetails_FilledApp(int companyId, int formType, int UserId)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["DBConnectionString"].ConnectionString))
        {
            using (SqlCommand cmd = new SqlCommand("CFSS_Check_UnitPaymentStatus_Accounts_FilledForm_verification", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@CompanyId", companyId);
                cmd.Parameters.AddWithValue("@fGPtbl_TUB_UserId", UserId);
                cmd.Parameters.AddWithValue("@FormType", formType);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();

                da.Fill(ds);

                if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    lblNSICPaidAmount.Text = ds.Tables[0].Rows[0]["AmountPaid"] != DBNull.Value ? Convert.ToDecimal(ds.Tables[0].Rows[0]["AmountPaid"]).ToString("N2") : "0.00";
                    lblNSICPaidGST.Text = ds.Tables[0].Rows[0]["TotalServiceTax"] != DBNull.Value ? Convert.ToDecimal(ds.Tables[0].Rows[0]["TotalServiceTax"]).ToString("N2") : "0.00";
                    lblNSICTransactionNo.Text = ds.Tables[0].Rows[0]["UTRNUMBER"].ToString();
                    lblNSICFeePaymentMode.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_PaymentType"].ToString();
                    lblNSICFeeBankname.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_BankName"].ToString();
                    lblNSICFeeBranch.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_BankBranch"].ToString();
                    lblNSICFeeTrDate.Text = ds.Tables[0].Rows[0]["TransactionDate"].ToString();
                    lblNsicFeeRemarks.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_PaymentRemarks"].ToString();
                    lblLedgerId.Text = ds.Tables[0].Rows[0]["Bank_LedgerId"].ToString();
                    lblLedgerName.Text = ds.Tables[0].Rows[0]["Bank_Ledgername"].ToString();


                    pnlInspectionAgency.Visible = true;
                    lblInspectionFee.Text = ds.Tables[0].Rows[0]["TotalPaid_Ins"].ToString();
                    lblInspectionTax.Text = ds.Tables[0].Rows[0]["TotalTaxPaid_Ins"].ToString(); 
                    lblInspectionPaymentMode.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_PaymentType_inspection"].ToString();
                    lblInspectionTranNumber.Text = ds.Tables[0].Rows[0]["UTRNUMBER_Ins"].ToString();
                    lblInspectionBankName.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_BankName_inspection"].ToString();
                    lblInspectionBranchname.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_BankBranch_inspection"].ToString();
                    lblInspectionTranDate.Text = ds.Tables[0].Rows[0]["TransactionDate_Ins"].ToString();
                    lblInspectionRemarks.Text = ds.Tables[0].Rows[0]["fGPtbl_PD_PaymentRemarks_Ins"].ToString();


                }

            }
        }
    }

}