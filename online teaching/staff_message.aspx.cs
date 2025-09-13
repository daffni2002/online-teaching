using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace online_teaching
{
    public partial class WebForm30 : System.Web.UI.Page
    {
        SqlConnection con; 
        SqlCommand cmd;
        

        protected void Page_Load(object sender, EventArgs e)
        {
            cmd= new SqlCommand();
            //con = new SqlConnection(Application["Constr"].ToString());
            con = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Select * from student1", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            con.Close();


        }
        public void BindToGrid()
        {
            cmd.CommandText = "Select * from student1";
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
            string sql = "SELECT * FROM student1";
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

        protected void Button3_Click(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            //con.Open();
            //SqlCommand cmd =new SqlCommand("instaff_message",con);
            //cmd.CommandType=CommandType.StoredProcedure;
            //cmd.Parameters.AddWithValue("@ename",);
            //cmd.Parameters.AddWithValue("@subjects",);
            //cmd.Parameters.AddWithValue("@sta_messages",);
            //cmd.Parameters.AddWithValue("@replay",);
            //cmd.Parameters.AddWithValue("@sta_status",);

            con = new SqlConnection(Application["Constr"].ToString());
            con.Open();
            cmd = new SqlCommand("instaff2", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@staffname", TextBox3.Text);
            cmd.Parameters.AddWithValue("@staffmessage", TextBox2.Text);
            Label7.Text = "Message sended...";
            int i = cmd.ExecuteNonQuery();
            con.Close();

        }

        //protected void btnSend_Click(object sender, EventArgs e)
        //{
        //    con = new SqlConnection(Application["Constr"].ToString());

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
        //            Label2.Text = "Message Sended..."; 
        //            con.Close();
        //            }
        //            //txtSender.Text = string.Empty;
        //            //txtReceiver.Text = string.Empty;
        //            //txtMessage.Text = string.Empty;
        //            //LoadMessages();

        //        }


        //    }

        //protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        //{
        //    if (e.CommandName == "MarkRead")
        //    {
        //        int rowIndex = Convert.ToInt32(e.CommandArgument);
        //        int messageId = Convert.ToInt32(GridView1.DataKeys[rowIndex].Value);

        //        using (SqlConnection con = new SqlConnection("constr"))
        //        {
        //            string query = "UPDATE Messages SET IsRead = 1 WHERE id = @id";
        //            using (SqlCommand cmd = new SqlCommand(query, con))
        //            {
        //                cmd.Parameters.AddWithValue("@id", messageId);

        //                con.Open();
        //                cmd.ExecuteNonQuery();
        //                con.Close();
        //            }
        //        }

        //        LoadMessages();
        //    }
        //}

        protected void txtMessage_TextChanged(object sender, EventArgs e)
        {

        }

        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {

        }

        protected void DataGrid1_DeleteCommand(object source, DataGridCommandEventArgs e)
        {
            cmd.CommandText = "='" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            BindToGrid();

        }
    }
}

