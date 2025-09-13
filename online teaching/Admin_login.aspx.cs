using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm4 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand();



        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            //lbl.Text = "";

            //if (txtname.Text == "admin" && txtpasss.Text == "admin")
            //{
            //    Response.Redirect("admin login_add branch.aspx");
            //}
            //else
            //{
            //    lbl.Text = "Invalid Detail";
            //}


            //conn.Open();
            //string sql = "select count (*) from staff where uid=@uid and @pwd=pwd";
            //cmd = new SqlCommand(sql, conn);
            //cmd.Parameters.AddWithValue("@uid", txtname.Text);
            //cmd.Parameters.AddWithValue("@pwd", txtpasss.Text);
            //int x = (int)cmd.ExecuteScalar();
            //if (x > 0)
            //{
                
            //    Response.Redirect("admin login_add branch.aspx");
            //}
            conn.Open();
            string sql = "select count (*) from adminlogin where username=@username and pwd=@pwd";
            cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@username", txtname.Text);
            cmd.Parameters.AddWithValue("@pwd", txtpasss.Text);
            int x = (int)cmd.ExecuteScalar();
            if (x > 0)
            {
                //Session["staff"] = TextBox1.Text;
                //Session["password"] = TextBox2.Text;
                Response.Redirect("admin login_add branch.aspx");
            }

        }
    }
    }
