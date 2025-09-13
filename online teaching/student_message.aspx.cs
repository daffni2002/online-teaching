using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Common;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm26 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            //MultiView1.ActiveViewIndex = 0;
            ////cmd = DataAdapter.Select_Status_TName(Session["email"].ToString(), 0);
            ////GridView2.DataSource = MDT;
            //GridView2.DataBind();
            //lblnew.Text = GridView2.Rows.Count.ToString();
            //Label2.Text= Session["student"].ToString();



            cmd = new SqlCommand();
            //con = new SqlConnection(Application["Constr"].ToString());
            con = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Select * from staff1", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            con.Close();

        }
        public void BindToGrid()
        {
            cmd.CommandText = "Select * from staff1";
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            con.Close();


        }

        public void BindData()
        {
            con.Open();
            string sql = "SELECT * FROM staff1";
            SqlCommand cmd = new SqlCommand(sql, con);
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            con.Close();

        }



        protected void GridView2_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Button5_Click(object sender, EventArgs e)
        {

        }

        protected void txtreply_TextChanged(object sender, EventArgs e)
        {
            
        }

        //protected void Button4_Click(object sender, EventArgs e)
        //{
        //    conn.Open();
        //    SqlCommand cmd = new SqlCommand("instu_message", conn);
        //    cmd.CommandType = CommandType.StoredProcedure;
        //    cmd.Parameters.AddWithValue("@stu_name",Label2.Text);
        //    cmd.Parameters.AddWithValue("@Sta_name",drpstaff.SelectedItem.Text);
        //    cmd.Parameters.AddWithValue("@subjects",txtsubmsg.Text);
        //    cmd.Parameters.AddWithValue("@sta_messages",txtmsgmsg.Text);
        //    cmd.Parameters.AddWithValue("@replay","");
        //    cmd.Parameters.AddWithValue("@sta_status",0);
        //    int x = cmd.ExecuteNonQuery();
        //    lblsendmsg.Text = "Message Send";
        //    conn.Close();
        //}

        //protected void btnSend_Click(object sender, EventArgs e)
        //{
        //    using (SqlConnection con = new SqlConnection())
        //    {
        //        string query = "INSERT INTO stumessage (sender, Receiver, MessageText) VALUES (@Sender, @Receiver, @MessageText)";
        //        using (SqlCommand cmd = new SqlCommand(query, con))
        //        {
        //            con.Open();
        //            cmd.Parameters.AddWithValue("@sender", txtSender.Text);
        //            cmd.Parameters.AddWithValue("@Receiver", txtReceiver.Text);
        //            cmd.Parameters.AddWithValue("@MessageText", txtMessage.Text);
        //            cmd.ExecuteNonQuery();
        //            con.Close();
        //        }
        //        txtSender.Text = string.Empty;
        //        txtReceiver.Text = string.Empty;
        //        txtMessage.Text = string.Empty;
                 
        //        LoadMessages();

        //    }


        //}

        protected void Button1_Click(object sender, EventArgs e)
        {
            con = new SqlConnection(Application["Constr"].ToString());
            con.Open();
            cmd = new SqlCommand("instudent2", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@studname", TextBox3.Text);
            cmd.Parameters.AddWithValue("@studmessage", TextBox2.Text);
            Label7.Text = "Message sended...";
            int i = cmd.ExecuteNonQuery();
            con.Close();

        }
    }
}
