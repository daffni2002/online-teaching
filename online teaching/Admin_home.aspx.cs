using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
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

            conn = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand();
 
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            conn.Open();
            string sql = "select count (*) from staff where stausername=@stausername and stapwd=@stapwd";
            cmd=new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@stausername", TextBox1.Text);
            cmd.Parameters.AddWithValue("@stapwd", TextBox2.Text);
            int x =(int) cmd.ExecuteScalar();
            if(x>0)
                
            {

                Session["staff"] = TextBox1.Text;
                Session["password"] = TextBox2.Text;
                
                Response.Redirect("staff_page.aspx");
            }

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            conn.Open();
            string sql = "select count (*) from student where stuusername=@stuusername and stupwd=@stupwd";
            cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@stuusername", TextBox3.Text);
            cmd.Parameters.AddWithValue("@stupwd", TextBox4.Text);
            int x = (int)cmd.ExecuteScalar();
            if (x > 0)
            {
                Session["student"] = TextBox3.Text;
                Session["password"] = TextBox4.Text;
                Response.Redirect("student_home.aspx");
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

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }
    }
}
    
