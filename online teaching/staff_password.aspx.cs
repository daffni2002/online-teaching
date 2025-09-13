using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm12 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection(Application["Constr"].ToString());

            cmd = new SqlCommand();
            cmd.Connection = con;
            if (!IsPostBack)
            {
                Label7.Text =Session ["staff"].ToString();
                
            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (TextBox1.Text == Session["password"].ToString())
            {
                if (TextBox1.Text == TextBox2.Text)
                {
                    Label8.Text = "new password does not same as current pass";
                }
                else
                { 
                    con.Open();
                    cmd = new SqlCommand("updadm", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@stausername", Label7.Text);
                    cmd.Parameters.AddWithValue("@stapwd", TextBox2.Text);
                    cmd.Parameters.AddWithValue("@staconfirmpwd", TextBox3.Text);
                    if (TextBox2.Text != TextBox3.Text)
                    {
                        Label8.Text = "Password Does Not Match";
                    }
                    else
                    {
                        int x = cmd.ExecuteNonQuery();
                        Label8.Text = " Password Update Successfully";
                        con.Close();
                    }
                }

            }
            else
            {
                Label8.Text = "Invalid Current Password";
            }
        }
    }
}
    
