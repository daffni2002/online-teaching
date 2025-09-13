using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm21 : System.Web.UI.Page
    {

        
        SqlConnection conn;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            cmd = new SqlCommand();
            cmd.Connection = conn;
            if (!IsPostBack)
            {
                Label7.Text = Session["username"].ToString();
            }

        }

        //protected void btnchangepass_Click(object sender, EventArgs e)
        //{
        //    lblmsg.Text = "";
        //    SqlConnection SQLConn = new SqlConnection("Data Source=LAPTOP-DESIM3QJ; Initial Catalog=project2; Integrated Security=True");
        //    SqlCommand cmd = new SqlCommand("select * from password where password='" + txtcurrentpass.Text + "'", SQLConn);
        //    DataTable DT = new DataTable();
        //   // SQLAdapter.Fill(DT);

        //    if (DT.Rows.Count == 0)
        //    {
        //        lblmsg.Text = "Invalid current password";
        //        lblmsg.ForeColor = System.Drawing.Color.Red;
        //    }
        //    else
        //    {
        //        cmd = new SqlCommand("update password set password='" + txtnewpass.Text + "' where email='" + Session["uname"].ToString() + "'", SQLConn);
        //        //SqlCommand.Fill(DT);
        //        lblmsg.Text = "Password changed successfully";
        //        lblmsg.ForeColor = System.Drawing.Color.Green;
        //    }
        //}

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
                    conn.Open();
                    cmd = new SqlCommand("changepassword", conn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@username", Label7.Text);
                    cmd.Parameters.AddWithValue("@password", TextBox2.Text);
                    cmd.Parameters.AddWithValue("@confirm_password", TextBox3.Text);
                    if (TextBox2.Text != TextBox3.Text)
                    {
                        Label8.Text = "Password Does Not Match";
                    }
                    else
                    {
                        int x = cmd.ExecuteNonQuery();
                        Label8.Text = " Password Update Successfully";
                        conn.Close();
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
    
