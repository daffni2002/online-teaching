using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm36 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Select * from feedback", conn);
            conn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();


        }
        public void BindToGrid()
        {
            cmd.CommandText = "Select * from feedback";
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
            string sql = "SELECT * FROM feedback";
            SqlCommand cmd = new SqlCommand(sql, conn);
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();

        }



        protected void DataGrid1_DeleteCommand(object source, DataGridCommandEventArgs e)
        {
            cmd.CommandText = "Delete  from feedback where stuname='" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
            BindToGrid();

        }
    }
}