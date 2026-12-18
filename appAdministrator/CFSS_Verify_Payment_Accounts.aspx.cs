using Microsoft.ReportingServices.ReportProcessing.ReportObjectModel;
using NSICGP_VBClassLibrary;
using NSICGP_VBClassLibrary;
using System;
using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel.Design;
using System.Configuration;
using System.Data;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls;

public partial class appAdministrator_Verify_Payment_Accounts_CFSS :  System.Web.UI.Page
{
    clsCompany objCompany;
    clsAmendment objAmendment;
    int UserId, RoleId, DepartmentId;
    string UserFullName;
    public int monetaryAction = 0;
    int successId, urlId, amendmentid = 0;
    string ToMail = string.Empty;
    string FromMail = string.Empty;
    string ccMail = string.Empty;
    string bccMail = string.Empty;
    string subject = string.Empty;
    string bodyMail = string.Empty;
    string UserEmailID = string.Empty;
    string compname, compid, branchname;

    Hashtable hashtbl = new Hashtable();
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

        if (!string.IsNullOrEmpty(Request.QueryString["StatusR"]))
        {
            string ChkStatus = "";
            ChkStatus = Request.QueryString["StatusR"];
            if (ChkStatus == "1")
            {                 
                ScriptManager.RegisterStartupScript(this.UpdatePanel3, typeof(string), "Alert", "alert('Data has been Posted successfully in CFSS Application.');", true);
            }
            //else if (ChkStatus == "2")
            //{                 
            //    ScriptManager.RegisterStartupScript(this.UpdatePanel3, typeof(string), "Alert", "alert('Data is already Present for the Given Unit. Please Visit https://nsicspronline.com/ and Click on Apply Online to fill all Details till 7th Steps.');", true);
            //}
            //else if (ChkStatus == "3")
            //{                  
            //    ScriptManager.RegisterStartupScript(this.UpdatePanel3, typeof(string), "Alert", "alert('Please Contact Administrator.');", true);
            //}
        }


        BindPaymentDetails(UserId);
        BindPaymentDetails_Filled(UserId);
    }

    protected void gvPaymentDetails_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "ViewPayment")
        {
            string[] args = e.CommandArgument.ToString().Split('|');

            int companyId = Convert.ToInt32(args[0]);
            int formType = Convert.ToInt32(args[1]);
            int PID = Convert.ToInt32(args[2]);
            Response.Redirect(
                "CFSS_PaymentVerification.aspx?CompanyId=" + companyId +
                "&FormType=" + formType + "&App=PendingApp" + "&PID=" + PID);
        }
    }

    protected void gv_Filled_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "ViewPayment")
        {
            string[] args = e.CommandArgument.ToString().Split('|');

            int companyId = Convert.ToInt32(args[0]);
            int formType = Convert.ToInt32(args[1]);
            int PID= Convert.ToInt32(args[2]);

            Response.Redirect(
                "CFSS_PaymentVerification.aspx?CompanyId=" + companyId +
                "&FormType=" + formType + "&App=FilledApp" + "&PID=" + PID);
        }
    }


    private void BindPaymentDetails_Filled(int UserId) //int companyId, int formType
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["DBConnectionString"].ConnectionString))
        {
            using (SqlCommand cmd = new SqlCommand("CFSS_Check_UnitPaymentStatus_Accounts_FilledForm", con)) //CFSS_Check_UnitPaymentStatus_Accounts_FilledForm
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@fGPtbl_TUB_UserId", UserId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                da.Fill(dt);

                gv_Filled.DataSource = dt;
                gv_Filled.DataBind();

                gv_Filled.Visible = dt.Rows.Count > 0;
            }
        }
    }




         private void BindPaymentDetails(int UserId) //int companyId, int formType
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["DBConnectionString"].ConnectionString))
        {
            using (SqlCommand cmd = new SqlCommand("CFSS_Check_UnitPaymentStatus_Accounts", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@fGPtbl_TUB_UserId", UserId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                da.Fill(dt);

                gvPaymentDetails.DataSource = dt;
                gvPaymentDetails.DataBind();

                gvPaymentDetails.Visible = dt.Rows.Count > 0;
            }
        }
    }
}