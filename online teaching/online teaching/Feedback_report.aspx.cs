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
    public partial class WebForm14 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            conn.Open();
            cmd = new SqlCommand("insfeedback", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@stuname", TextBox1.Text);
            cmd.Parameters.AddWithValue("@stumobile", TextBox3.Text);
            cmd.Parameters.AddWithValue("@stufeedback", TextBox2.Text);
            Label7.Text = "Feedback sended...";
            int i = cmd.ExecuteNonQuery();
            conn.Close();

        }
    }
}