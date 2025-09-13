using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm24 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;

        
        protected void Page_Load(object sender, EventArgs e)
        {
            lbl.Text = "";
            lblsave.Text = "";
            if (Page.IsPostBack == false)
            {
                cmd = UADapter.Select_By_Staff(Session["name"].ToString());
                DataGrid1.DataSource = UDT;
                DataGrid1.DataBind();
                lbl.Text = "Total = " + DataGrid1.Rows.Count.ToString();
            }
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
    


        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {

                FileUpload1.SaveAs(@"D:\Html exercises" + FileUpload1.FileName);
                lblsave.Text = "File Uploaded: " + FileUpload1.FileName;
            }
            else
            {
                lblsave.Text = "No File Uploaded.";
            }

            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();


        }

        protected void DataGrid1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Button1_Click1(object sender, EventArgs e)
        {


        }
    }
}