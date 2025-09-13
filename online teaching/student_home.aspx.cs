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
    public partial class WebForm17 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
           
            conn = new SqlConnection(Application["Constr"].ToString());

            Label1.Text = Session["student"].ToString();
            if (!IsPostBack)
                updatedata();

        }
        public void updatedata()
        {
            string str = Label1.Text;
            conn.Open();
            SqlCommand cmd = new SqlCommand("select * from student where stuname='" + str + "'", conn);
            SqlDataReader dt = cmd.ExecuteReader();
            if (dt.Read())
                TextBox2.Text = dt[2].ToString();
            TextBox3.Text = dt[1].ToString();
            TextBox4.Text = dt[3].ToString();
            TextBox5.Text = dt[4].ToString();
            TextBox6.Text = dt[5].ToString();
            TextBox7.Text = dt[6].ToString();
            //TextBox7.Text = dt[7].ToString();
            conn.Close();

        }


        protected void btnchange_Click(object sender, EventArgs e)
        {

        }

        //protected void Button1_Click(object sender, EventArgs e)
        //{
        //    conn = new SqlConnection(Application["Constr"].ToString());

        //        conn.Open();
        //        cmd = new SqlCommand("studentupdate", conn);
        //        cmd.CommandType = CommandType.StoredProcedure;
        //        cmd.Parameters.AddWithValue("@stuname", lblname.Text);
        //        cmd.Parameters.AddWithValue("@stucourse", TextBox1.Text);
        //        cmd.Parameters.AddWithValue("@stuemail", txtemail.Text);
        //        cmd.Parameters.AddWithValue("@stumobile", txtmobile.Text);
        //        cmd.Parameters.AddWithValue("@stuaddress", txtadd.Text);
        //        cmd.Parameters.AddWithValue("@stucity", txtcity.Text);
        //        cmd.Parameters.AddWithValue("@stupincode", txtpin.Text);
        //        int x = cmd.ExecuteNonQuery();
        //        Label2.Text = "Updated Sucessfully...";
        //       updatedata();
           

        //}

        protected void Button1_Click1(object sender, EventArgs e)
        {
            //conn = new SqlConnection(Application["Constr"].ToString());

            conn.Open();
            cmd = new SqlCommand("studentupdate", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@stuname", Label1.Text);
            cmd.Parameters.AddWithValue("@stuemail", TextBox2.Text);
            cmd.Parameters.AddWithValue("@stumobile", TextBox3.Text);
            cmd.Parameters.AddWithValue("@stuaddress", TextBox4.Text);
            cmd.Parameters.AddWithValue("@stucity", TextBox5.Text);
            cmd.Parameters.AddWithValue("@stupincode", TextBox6.Text);
            cmd.Parameters.AddWithValue("@stucourse", TextBox7.Text);
            //cmd.Parameters.AddWithValue("@staexp", TextBox7.Text);
            int x = cmd.ExecuteNonQuery();
            Label13.Text = "  Updated Successfully..";
            conn.Close();
           // updatedata();


        }
    }

    }
    

