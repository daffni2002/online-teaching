using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace online_teaching
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        SqlConnection con;//= new SqlConnection("Data Source=LAPTOP-DESIM3QJ; Integrated Security=true;Initial Catalog= project2; uid=sa; Password=sql;");
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("Select * from staff", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            con.Close();

            //con = new SqlConnection(Application["Constr"].ToString());
            //cmd = new SqlCommand("SELECT [staffname], [staffeducation], [staffexp], [staffbranch] FROM [staff] ", con);
            //con.Open();
            //SqlDataReader dr = cmd.ExecuteReader();
            //DataGrid1.DataSource = dr;
            //DataGrid1.DataBind();
            //dr.Close();
            //con.Close();


        }
        public void BindToGrid()
        {
            cmd.CommandText = "Select * from staff";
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
            string sql = "SELECT * FROM staff";
            SqlCommand cmd = new SqlCommand(sql, con);
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;
            DataGrid1.DataBind();
            dr.Close();
            con.Close();

        }







       

        protected void DataGrid1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void DataGrid1_DeleteCommand(object source, DataGridCommandEventArgs e)
        {
        cmd.CommandText = "Delete  from staff where staname='" + DataGrid1.DataKeys[e.Item.ItemIndex] + "'";
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        BindToGrid();

    }
    }
}