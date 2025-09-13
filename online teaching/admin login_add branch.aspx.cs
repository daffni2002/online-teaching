using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm7 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;



        protected void Page_Load(object sender, EventArgs e)
        {
            //if(!IsPostBack)

            conn = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Select * from addbranch", conn);
            conn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();


        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            conn.Open();
            cmd = new SqlCommand("insbranch", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@branchname", TextBox1.Text);
            int i = cmd.ExecuteNonQuery();
            lblerror.Text = "Branch Added...";
            conn.Close();
        }
        public void BindToGrid()
        {
            cmd.CommandText = "Select * from addbranch";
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
            string sql = "SELECT * FROM addbranch";
            SqlCommand cmd = new SqlCommand(sql, conn);
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            conn.Close();

        }


        protected void GridView2_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }


        protected void DataGrid1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        //protected void DataGrid1_DeleteCommand(object source, DataGridCommandEventArgs e)
        //{
        //    cmd.CommandText = "Delete  from addbranch where branchname= '" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
        //    conn.Open();
        //    cmd.ExecuteNonQuery();
        //    conn.Close();
        //    BindToGrid();


        //}

        protected void DataGrid1_SelectedIndexChanged1(object sender, EventArgs e)
        {
            //addbranch
        }

        protected void DataGrid1_DeleteCommand1(object source, DataGridCommandEventArgs e)
        {
            //cmd.CommandText = "Delete  from addbranch where branchname= '" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
            //conn.Open();
            //cmd.ExecuteNonQuery();
            //conn.Close();
            //BindToGrid();
            conn = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Delete from addbranch where branchname=" + DataGrid1.DataKeys[e.Item.ItemIndex].ToString(), conn);
            conn.Open();
            int rows = cmd.ExecuteNonQuery();
            if (rows > 0)
            {
                Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "Deleted", "<script>alert('Deleted Successfully')</script>");
                conn.Close();
                BindData();

            }
        }
    }
}
