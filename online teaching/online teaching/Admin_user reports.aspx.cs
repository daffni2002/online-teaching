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
    public partial class WebForm8 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Select * from student", conn);
            conn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();


        }
        public void BindToGrid()
        {
            cmd.CommandText = "Select * from student";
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
            string sql = "SELECT * FROM student";
            SqlCommand cmd = new SqlCommand(sql, conn);
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();
        }

            protected void DataGrid1_SelectedIndexChanged(object sender, EventArgs e)
            {

            }

        protected void DataGrid1_DeleteCommand(object source, DataGridCommandEventArgs e)
        {
            cmd.CommandText = "Delete  from student where stuname='" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
            BindToGrid();
        }
    }
    }
