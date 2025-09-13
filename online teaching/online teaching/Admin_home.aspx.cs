using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace online_teaching
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {


        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Label8.Text = "";

            if (TextBox1.Text == "staff" && TextBox2.Text == "staff")
            {
                Response.Redirect("staff_page.aspx");
            }
            else
            {
                Label8.Text = "Invalid Detail";
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Label9.Text = "";
            
            if (TextBox3.Text == "student" && TextBox4.Text == "student")
            {
                
                Response.Redirect("student_home.aspx");  
            }
            else
            {

                Label9.Text = "Login Error !!";

            }

            
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            TextBox3.Text = "";
            TextBox4.Text = "";
            
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
        }
    }
}
    
