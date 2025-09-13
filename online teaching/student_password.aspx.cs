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
    public partial class WebForm29 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (TextBox1.Text == Session["password"].ToString())
            {
                if (TextBox1.Text==TextBox2.Text)
                {
                    Label9.Text = "new password does not same as current pass";
                }
                else
                {
                    con.Open();
                    cmd = new SqlCommand("updstu",con);
                    cmd.CommandType=CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@stuusername",Label9.Text);
                    cmd.Parameters.AddWithValue("@stupwd", TextBox2.Text);
                    cmd.Parameters.AddWithValue("@stuconfirmpwd", TextBox3.Text);
                    if(TextBox2.Text!=TextBox3.Text)
                    {
                        Label10.Text = "Password Does Not Match";
                    }
                    else
                    {
                        int x=cmd.ExecuteNonQuery();
                        Label10.Text = "Password Update Successfully";
                        con.Close();
                    }
                }
            }
            else
            {
                Label10.Text = "Invalid Current Password";
            }
            
        }

    protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection(Application["Constr"].ToString());

            cmd = new SqlCommand();
            cmd.Connection = con;
            if (!IsPostBack)
            {
               // Label9.Text = Session["student"].ToString();

            }




        }

    }
}