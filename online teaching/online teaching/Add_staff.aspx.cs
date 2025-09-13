using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm15 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            conn=new SqlConnection(Application["Constr"].ToString());
            conn.Open();
            cmd = new SqlCommand("insstaff", conn);  
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@staname", TextBox1.Text);
            cmd.Parameters.AddWithValue("@stamobile", TextBox2.Text);
            cmd.Parameters.AddWithValue("@staemail", TextBox3.Text);
            cmd.Parameters.AddWithValue("@staaddress", TextBox4.Text);
            cmd.Parameters.AddWithValue("@stacity", TextBox5.Text);
            cmd.Parameters.AddWithValue("@stapincode", TextBox6.Text);
            cmd.Parameters.AddWithValue("@staeducation",TextBox7.Text);
            cmd.Parameters.AddWithValue("@staexp", TextBox8.Text);
            cmd.Parameters.AddWithValue("@stabranch",  DropDownList1.Text);
            cmd.Parameters.AddWithValue("@staimg", "FileUpload1");
            cmd.Parameters.AddWithValue("@stausername", TextBox9.Text);
            cmd.Parameters.AddWithValue("@stapwd", TextBox10.Text);
            lblerror.Text = "Staff Added...";
            int i = cmd.ExecuteNonQuery();
            conn.Close();





        }
    }
}