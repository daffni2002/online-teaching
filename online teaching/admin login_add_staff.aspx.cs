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
    public partial class WebForm25 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        private void LoadStaffDetails(string staffID)
        {
            using (SqlConnection conn = new SqlConnection())
            {
                string query = "SELECT * FROM Staff WHERE StaffID = @StaffID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@StaffID", staffID);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    TextBox1.Text = reader["staemail"].ToString();
                    TextBox2.Text = reader["stamobile"].ToString();
                    TextBox3.Text = reader["staaddress"].ToString() ;
                    TextBox4.Text = reader["stacity"].ToString();
                    TextBox5.Text = reader["stamobile"].ToString();
                    TextBox6.Text = reader["staeducation"].ToString();
                    TextBox7.Text = reader["staexp"].ToString();
                }
                conn.Close();
            }
        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            conn.Open();
            cmd = new SqlCommand("insstaff", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@staname", TextBox1.Text);
            cmd.Parameters.AddWithValue("@stamobile", TextBox2.Text);
            cmd.Parameters.AddWithValue("@staemail", TextBox3.Text);
            cmd.Parameters.AddWithValue("@staaddress", TextBox4.Text);
            cmd.Parameters.AddWithValue("@stacity", TextBox5.Text);
            cmd.Parameters.AddWithValue("@stapincode", TextBox6.Text);
            cmd.Parameters.AddWithValue("@staeducation", TextBox7.Text);
            cmd.Parameters.AddWithValue("@staexp", TextBox8.Text);
            cmd.Parameters.AddWithValue("@stabranch", DropDownList1.Text);
            cmd.Parameters.AddWithValue("@staimg", "FileUpload1");
            cmd.Parameters.AddWithValue("@stausername", TextBox9.Text);
            cmd.Parameters.AddWithValue("@stapwd", TextBox10.Text);
            cmd.Parameters.AddWithValue("@staconfirmpwd", TextBox11.Text);
            SqlDataReader dr;

            lblerror.Text = "Staff Added...";
            int i = cmd.ExecuteNonQuery();
            conn.Close();
            //TextBox1.Text = Session["staff"].ToString();

        }
    }
}