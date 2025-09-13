using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm33 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Select * from staff", conn);
            conn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();


        }
        public void BindToGrid()
        {
            cmd.CommandText = "Select * from staff";
            conn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();


        }

        public void BindData()
        {
            conn.Open();
            string sql = "SELECT * FROM staff";
            SqlCommand cmd = new SqlCommand(sql, conn);
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();

        }



        protected void DataGrid1_DeleteCommand(object source, DataGridCommandEventArgs e)
        {
            cmd.CommandText = "='" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
            BindToGrid();


        }

        protected void DataGrid1_SelectedIndexChanged(object sender, EventArgs e)
        {
           

        }

        protected void DataGrid1_DeleteCommand1(object source, DataGridCommandEventArgs e)
        {
            cmd.CommandText = "Delete  from staff where staname='" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
            BindToGrid();

        }

        protected void DataGrid1_SelectedIndexChanged1(object sender, EventArgs e)
        {

        }
    }
}