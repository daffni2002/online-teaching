using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm22 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

            con = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand();

            Label1.Text = Session["staff"].ToString();
            if(!IsPostBack)
            updatedata();


        }
        public void updatedata()
        {
            string str = Label1.Text;
            con.Open();
            SqlCommand cmd = new SqlCommand("select * from staff where staname='" + str + "'", con);
            SqlDataReader dt = cmd.ExecuteReader();
            if (dt.Read())
                TextBox1.Text = dt[2].ToString();
            TextBox2.Text = dt[1].ToString();
            TextBox3.Text = dt[3].ToString();
            TextBox4.Text = dt[4].ToString();
            TextBox5.Text = dt[5].ToString();
            TextBox6.Text = dt[6].ToString();
            TextBox7.Text = dt[7].ToString();
            con.Close();

        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            //con = new SqlConnection(Application["Constr"].ToString());
            con.Open();
            cmd = new SqlCommand("updstaff", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@staname", Label1.Text);
            cmd.Parameters.AddWithValue("@staemail", TextBox1.Text);
            cmd.Parameters.AddWithValue("@stamobile",TextBox2.Text);
            cmd.Parameters.AddWithValue("@staaddress", TextBox3.Text);
            cmd.Parameters.AddWithValue("@stacity",TextBox4.Text);
            cmd.Parameters.AddWithValue("@stapincode",TextBox5.Text);
            cmd.Parameters.AddWithValue("@staeducation",TextBox6.Text);
            cmd.Parameters.AddWithValue("@staexp", TextBox7.Text);
                int x = cmd.ExecuteNonQuery();
                Label12.Text = "  Updated Successfully..";
                con.Close();
            updatedata();
            }
        }

    }
            



        

 